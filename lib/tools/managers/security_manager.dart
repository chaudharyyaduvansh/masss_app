
import 'dart:math';


class SecurityManager
{
  /// Generate Crypto Unique Random Number.
  static List<int> generateUniqueRandomNumber(int length)
  {
    final Random random = Random.secure();
    var values = List<int>.generate(length, (i) => random.nextInt(256));
    return values;
  }

  /// Shuffle data with given keys and return pure data.
  static List<int> shuffleDataWithGivenKey(List<int> buffer, int dataLength, List<int> shuffleKey, int keyLen)
  {
    int iKeyIndex = 0;
    for(int i=0;i<dataLength;i++)
    {
      buffer[i] = buffer[i] ^ shuffleKey[iKeyIndex];
      iKeyIndex++;
      if(iKeyIndex==keyLen){
        iKeyIndex = 0;
      }
    }
    return buffer;
  }

  /// Exclude shuffle key from data and shuffle.
  static List<int> excludeRandomBytesAndShuffle(List<int> buffer, int len, int keyLen)
  {
    late List<int> randomBytesForShuffle = [];
    late List<int> data = [];
    for(int i=0;i<len;i++)
    {
      if(i<keyLen){
        randomBytesForShuffle.add(buffer[i]);
      }
      else{
        data.add(buffer[i]);
      }
    }
    return shuffleDataWithGivenKey(data, data.length, randomBytesForShuffle, randomBytesForShuffle.length);
  }

  /// Remove 2 bytes data witch is length data in bytes.
  static List<int> excludeBytesByLength(List<int> buffer, int lenWithData , int dataLen)
  {
    late List<int> randomBytesForShuffle = [];
    late List<int> messageData = [];
    for(int i=0;i<lenWithData;i++)
    {
      if(i<dataLen){
        randomBytesForShuffle.add(buffer[i]);
      }
      else{
        messageData.add(buffer[i]);
      }
    }
    return messageData;
  }

  /// Add 2 byte length of data.
  static List<int> includeBytesOfDataLength(List<int> buffer, int dataLen, int lenOfLengthOfBytes)
  {
    late List<int> appendData = [];
    for(int i =0;i<dataLen+lenOfLengthOfBytes;i++)
    {
      if(i==0){
        appendData[i] = dataLen;
      }else if(i==1) {
        appendData[i] = 0;
      }
      else{
        appendData[i] = buffer[i-2];
      }
    }
    return  appendData;
  }

  /// Add and shuffle random bytes with data
  static List<int> includeRandomBytesWithData(List<int> buffer, int dataLen, List<int> shuffleKey, int shuffleKeyLen)
  {
    List<int> shuffledData = shuffleDataWithGivenKey(buffer, dataLen, shuffleKey, shuffleKeyLen);
    List<int> dataWithShuffledKey = [];
    for(int i=0;i<dataLen+shuffleKeyLen;i++){
      if(i<shuffleKeyLen){
        dataWithShuffledKey[i]=shuffleKey[i];
      }else{
        dataWithShuffledKey[i]=shuffledData[i-shuffleKeyLen];
      }
    }
    return dataWithShuffledKey;
  }


  /// /////////////////////////// ///
  /// /////////////////////////// ///
  ///   ECIS Computation Related    ///
  /// /////////////////////////// ///
  /// /////////////////////////// ///


  static int EllipticCurve = 5;

  static void execute7(int curveValue, List<int> pData, int pLen, List<int> nData, int nLen)
  {
    int ecBit = SecuritySupport.GetECBitByIndex(curveValue);
  }
}

class SecuritySupport
{
  static int GetECBitByIndex(int ct)
  {
    int ecBit = 256;

    switch(ct)
    {
      case 1:
        ecBit = 192;
        break;
      case 2:
        ecBit = 224;
        break;
      case 3:
        ecBit = 256;
        break;
      case 4:
        ecBit = 384;
        break;
      case 5:
        ecBit = 521;
        break;
      case 9://test009b1:
        ecBit = 9;
        break;
      default:
        ecBit = 256;
        break;
    }

    return ecBit;
  }

}
