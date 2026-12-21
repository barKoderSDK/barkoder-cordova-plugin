/********* BarkoderScanner.m Cordova Plugin Implementation *******/

#import <UIKit/UIKit.h>
#import <Cordova/CDV.h>
#import "BarkoderSDK/BarkoderSDK.h"

@interface BarkoderScanner : CDVPlugin {
}

// Barkoder methods
- (void)initialize:(CDVInvokedUrlCommand*)command;
- (void)registerWithLicenseKey:(CDVInvokedUrlCommand*)command;
- (void)setZoomFactor:(CDVInvokedUrlCommand*)command;
- (void)setFlashEnabled:(CDVInvokedUrlCommand*)command;
- (void)setPreviewMirrored:(CDVInvokedUrlCommand*)command;
- (void)startCamera:(CDVInvokedUrlCommand*)command;
- (void)startScanning:(CDVInvokedUrlCommand*)command;
- (void)stopScanning:(CDVInvokedUrlCommand*)command;
- (void)pauseScanning:(CDVInvokedUrlCommand*)command;
- (void)freezeScanning:(CDVInvokedUrlCommand*)command;
- (void)unfreezeScanning:(CDVInvokedUrlCommand*)command;
- (void)captureImage:(CDVInvokedUrlCommand*)command;
- (void)scanImage:(CDVInvokedUrlCommand*)command;
- (void)setLocationLineColor:(CDVInvokedUrlCommand*)command;
- (void)setLocationLineWidth:(CDVInvokedUrlCommand*)command;
- (void)setRoiLineColor:(CDVInvokedUrlCommand*)command;
- (void)setRoiLineWidth:(CDVInvokedUrlCommand*)command;
- (void)setRoiOverlayBackgroundColor:(CDVInvokedUrlCommand*)command;
- (void)setCloseSessionOnResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)setImageResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)setLocationInImageResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)setRegionOfInterest:(CDVInvokedUrlCommand*)command;
- (void)setThreadsLimit:(CDVInvokedUrlCommand*)command;
- (void)setLocationInPreviewEnabled:(CDVInvokedUrlCommand*)command;
- (void)setPinchToZoomEnabled:(CDVInvokedUrlCommand*)command;
- (void)setRegionOfInterestVisible:(CDVInvokedUrlCommand*)command;
- (void)setBarkoderResolution:(CDVInvokedUrlCommand*)command;
- (void)setRoiCenterMark:(CDVInvokedUrlCommand*)command;
- (void)setBeepOnSuccessEnabled:(CDVInvokedUrlCommand*)command;
- (void)setVibrateOnSuccessEnabled:(CDVInvokedUrlCommand*)command;
- (void)showLogMessages:(CDVInvokedUrlCommand*)command;
- (void)setBarcodeTypeLengthRange:(CDVInvokedUrlCommand*)command;
- (void)setEncodingCharacterSet:(CDVInvokedUrlCommand*)command;
- (void)setDecodingSpeed:(CDVInvokedUrlCommand*)command;
- (void)setFormattingType:(CDVInvokedUrlCommand*)command;
- (void)setCode11ChecksumType:(CDVInvokedUrlCommand*)command;
- (void)setMsiChecksumType:(CDVInvokedUrlCommand*)command;
- (void)setCode39ChecksumType:(CDVInvokedUrlCommand*)command;
- (void)setBarcodeTypeEnabled:(CDVInvokedUrlCommand*)command;
- (void)setMulticodeCachingEnabled:(CDVInvokedUrlCommand*)command;
- (void)setMulticodeCachingDuration:(CDVInvokedUrlCommand*)command;
- (void)setMaximumResultsCount:(CDVInvokedUrlCommand*)command;
- (void)setBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)setThresholdBetweenDuplicatesScans:(CDVInvokedUrlCommand*)command;
- (void)setResultConfirmationCount:(CDVInvokedUrlCommand*)command;
- (void)setResultConfirmationTimeoutMs:(CDVInvokedUrlCommand*)command;
- (void)setResultConfirmationMinDurationMs:(CDVInvokedUrlCommand*)command;
- (void)setUpcEanDeblurEnabled:(CDVInvokedUrlCommand*)command;
- (void)setMisshaped1DEnabled:(CDVInvokedUrlCommand*)command;
- (void)setEnableVINRestrictions:(CDVInvokedUrlCommand*)command;
- (void)setDatamatrixDpmModeEnabled:(CDVInvokedUrlCommand*)command;
- (void)setQrDpmModeEnabled:(CDVInvokedUrlCommand*)command;
- (void)setQrMicroDpmModeEnabled:(CDVInvokedUrlCommand*)command;
- (void)setQrMultiPartMergeEnabled:(CDVInvokedUrlCommand*)command;
- (void)configureBarkoder:(CDVInvokedUrlCommand*)command;
- (void)setIdDocumentMasterChecksumEnabled:(CDVInvokedUrlCommand*)command;
- (void)setUPCEexpandToUPCA:(CDVInvokedUrlCommand *)command;
- (void)setUPCE1expandToUPCA:(CDVInvokedUrlCommand *)command;
- (void)setCustomOption:(CDVInvokedUrlCommand *)command;
- (void)setCustomOptionGlobal:(CDVInvokedUrlCommand *)command;
- (void)setScanningIndicatorColor:(CDVInvokedUrlCommand *)command;
- (void)setScanningIndicatorWidth:(CDVInvokedUrlCommand *)command;
- (void)setScanningIndicatorAnimation:(CDVInvokedUrlCommand *)command;
- (void)setScanningIndicatorAlwaysVisible:(CDVInvokedUrlCommand *)command;
- (void)setDynamicExposure:(CDVInvokedUrlCommand *)command;
- (void)setExposureCompensationSequence:(CDVInvokedUrlCommand *)command;
- (void)setCentricFocusAndExposure:(CDVInvokedUrlCommand *)command;
- (void)setEnableComposite:(CDVInvokedUrlCommand *)command;
- (void)setVideoStabilization:(CDVInvokedUrlCommand *)command;
- (void)setCamera:(CDVInvokedUrlCommand *)command;
- (void)setShowDuplicatesLocations:(CDVInvokedUrlCommand *)command;
- (void)setARMode:(CDVInvokedUrlCommand *)command;
- (void)setARResultDisappearanceDelayMs:(CDVInvokedUrlCommand *)command;
- (void)setARLocationTransitionSpeed:(CDVInvokedUrlCommand *)command;
- (void)setAROverlayRefresh:(CDVInvokedUrlCommand *)command;
- (void)setARSelectedLocationColor:(CDVInvokedUrlCommand *)command;
- (void)setARNonSelectedLocationColor:(CDVInvokedUrlCommand *)command;
- (void)setARSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command;
- (void)setARNonSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command;
- (void)setARLocationType:(CDVInvokedUrlCommand *)command;
- (void)setARDoubleTapToFreezeEnabled:(CDVInvokedUrlCommand *)command;
- (void)setARImageResultEnabled:(CDVInvokedUrlCommand *)command;
- (void)setARBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand *)command;
- (void)setARResultLimit:(CDVInvokedUrlCommand *)command;
- (void)setARContinueScanningOnLimit:(CDVInvokedUrlCommand *)command;
- (void)setAREmitResultsAtSessionEndOnly:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderHeight:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderShowMode:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderMaxTextHeight:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderMinTextHeight:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderTextColorSelected:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderTextColorNonSelected:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderHorizontalTextMargin:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderVerticalTextMargin:(CDVInvokedUrlCommand *)command;
- (void)setARHeaderTextFormat:(CDVInvokedUrlCommand *)command;
- (void)setARReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command;
- (void)setARDisplayOnlyMatchedResults:(CDVInvokedUrlCommand *)command;
- (void)configureCloseButton:(CDVInvokedUrlCommand *)command;
- (void)configureFlashButton:(CDVInvokedUrlCommand *)command;
- (void)configureZoomButton:(CDVInvokedUrlCommand *)command;
- (void)selectVisibleBarcodes:(CDVInvokedUrlCommand*)command;
- (void)resetARCache:(CDVInvokedUrlCommand*)command;
- (void)setPowerSavingMode:(CDVInvokedUrlCommand *)command;

- (void)isFlashAvailable:(CDVInvokedUrlCommand*)command;
- (void)isPreviewMirrored:(CDVInvokedUrlCommand*)command;
- (void)isCloseSessionOnResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)isImageResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)isLocationInImageResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)isLocationInPreviewEnabled:(CDVInvokedUrlCommand*)command;
- (void)isPinchToZoomEnabled:(CDVInvokedUrlCommand*)command;
- (void)isRegionOfInterestVisible:(CDVInvokedUrlCommand*)command;
- (void)isBeepOnSuccessEnabled:(CDVInvokedUrlCommand*)command;
- (void)isVibrateOnSuccessEnabled:(CDVInvokedUrlCommand*)command;
- (void)getVersion:(CDVInvokedUrlCommand*)command;
- (void)getLibVersion:(CDVInvokedUrlCommand*)command;
- (void)getLocationLineColorHex:(CDVInvokedUrlCommand*)command;
- (void)getRoiLineColorHex:(CDVInvokedUrlCommand*)command;
- (void)getRoiOverlayBackgroundColorHex:(CDVInvokedUrlCommand*)command;
- (void)getMaxZoomFactor:(CDVInvokedUrlCommand*)command;
- (void)getCurrentZoomFactor:(CDVInvokedUrlCommand *)command;
- (void)getLocationLineWidth:(CDVInvokedUrlCommand*)command;
- (void)getRoiLineWidth:(CDVInvokedUrlCommand*)command;
- (void)getRegionOfInterest:(CDVInvokedUrlCommand*)command;
- (void)getBarcodeTypeLengthRange:(CDVInvokedUrlCommand*)command;
- (void)getMsiChecksumType:(CDVInvokedUrlCommand*)command;
- (void)getCode39ChecksumType:(CDVInvokedUrlCommand*)command;
- (void)getCode11ChecksumType:(CDVInvokedUrlCommand*)command;
- (void)getEncodingCharacterSet:(CDVInvokedUrlCommand*)command;
- (void)getDecodingSpeed:(CDVInvokedUrlCommand*)command;
- (void)getFormattingType:(CDVInvokedUrlCommand*)command;
- (void)getThreadsLimit:(CDVInvokedUrlCommand*)command;
- (void)getMaximumResultsCount:(CDVInvokedUrlCommand*)command;
- (void)isBarcodeTypeEnabled:(CDVInvokedUrlCommand*)command;
- (void)getMulticodeCachingEnabled:(CDVInvokedUrlCommand*)command;
- (void)getMulticodeCachingDuration:(CDVInvokedUrlCommand*)command;
- (void)isUpcEanDeblurEnabled:(CDVInvokedUrlCommand*)command;
- (void)isMisshaped1DEnabled:(CDVInvokedUrlCommand*)command;
- (void)isBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand*)command;
- (void)getThresholdBetweenDuplicatesScans:(CDVInvokedUrlCommand*)command;
- (void)getResultConfirmationCount:(CDVInvokedUrlCommand*)command;
- (void)getResultConfirmationTimeoutMs:(CDVInvokedUrlCommand*)command;
- (void)getResultConfirmationMinDurationMs:(CDVInvokedUrlCommand*)command;
- (void)isVINRestrictionsEnabled:(CDVInvokedUrlCommand*)command;
- (void)getBarkoderResolution:(CDVInvokedUrlCommand*)command;
- (void)getRoiCenterMark:(CDVInvokedUrlCommand*)command;
- (void)isDatamatrixDpmModeEnabled:(CDVInvokedUrlCommand*)command;
- (void)isQrDpmModeEnabled:(CDVInvokedUrlCommand*)command;
- (void)isQrMicroDpmModeEnabled:(CDVInvokedUrlCommand*)command;
- (void)isQrMultiPartMergeEnabled:(CDVInvokedUrlCommand*)command;
- (void)isIdDocumentMasterChecksumEnabled:(CDVInvokedUrlCommand*)command;
- (void)getScanningIndicatorColorHex:(CDVInvokedUrlCommand *)command;
- (void)getScanningIndicatorWidth:(CDVInvokedUrlCommand *)command;
- (void)getScanningIndicatorAnimation:(CDVInvokedUrlCommand *)command;
- (void)isScanningIndicatorAlwaysVisible:(CDVInvokedUrlCommand *)command;
- (void)getShowDuplicatesLocations:(CDVInvokedUrlCommand *)command;
- (void)getARMode:(CDVInvokedUrlCommand *)command;
- (void)getARResultDisappearanceDelayMs:(CDVInvokedUrlCommand *)command;
- (void)getARLocationTransitionSpeed:(CDVInvokedUrlCommand *)command;
- (void)getAROverlayRefresh:(CDVInvokedUrlCommand *)command;
- (void)getARSelectedLocationColor:(CDVInvokedUrlCommand *)command;
- (void)getARNonSelectedLocationColor:(CDVInvokedUrlCommand *)command;
- (void)getARSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command;
- (void)getARNonSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command;
- (void)getARLocationType:(CDVInvokedUrlCommand *)command;
- (void)isARDoubleTapToFreezeEnabled:(CDVInvokedUrlCommand *)command;
- (void)isARImageResultEnabled:(CDVInvokedUrlCommand *)command;
- (void)isARBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand *)command;
- (void)getARResultLimit:(CDVInvokedUrlCommand *)command;
- (void)getARContinueScanningOnLimit:(CDVInvokedUrlCommand *)command;
- (void)getAREmitResultsAtSessionEndOnly:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderHeight:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderShowMode:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderMaxTextHeight:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderMinTextHeight:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderTextColorSelected:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderTextColorNonSelected:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderHorizontalTextMargin:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderVerticalTextMargin:(CDVInvokedUrlCommand *)command;
- (void)getARHeaderTextFormat:(CDVInvokedUrlCommand *)command;
- (void)getARReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command;
- (void)getARDisplayOnlyMatchedResults:(CDVInvokedUrlCommand *)command;
- (void)getPowerSavingMode:(CDVInvokedUrlCommand *)command;
- (void)getDeviceId:(CDVInvokedUrlCommand *)command;
- (void)setMatchFilter:(CDVInvokedUrlCommand *)command;
- (void)getMatchFilter:(CDVInvokedUrlCommand *)command;
- (void)setReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command;
- (void)getReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command;


// Enum to represent different Barkoder error types
typedef NS_ENUM(NSInteger, BarkoderErrors) {
    BARKODER_VIEW_DESTROYED = 1,
    INVALID_RESOLUTION,
    THREADS_LIMIT_NOT_SET,
    ROI_NOT_SET,
    COLOR_NOT_SET,
    BARCODE_TYPE_NOT_FOUNDED,
    BARCODE_TYPE_NOT_SUPPORTED,
    DECODING_SPEED_NOT_FOUNDED,
    FORMATTING_TYPE_NOT_FOUNDED,
    LENGTH_RANGE_NOT_VALID,
    CHECKSUM_TYPE_NOT_FOUNDED,
    BARKODER_CONFIG_IS_NOT_VALID,
    INVALID_CAMERA_POSITION
};

// Method to get the error code based on the error type
- (NSString *)barkoderErrorCode:(BarkoderErrors)error;
// Method to get the error message based on the error type
- (NSString *)barkoderErorrMessage:(BarkoderErrors)error;

- (void)setLocationCornerRadius:(CDVInvokedUrlCommand *)command;
- (void)getLocationCornerRadius:(CDVInvokedUrlCommand *)command;
- (void)setShowFrameCandidates:(CDVInvokedUrlCommand *)command;
- (void)getShowFrameCandidates:(CDVInvokedUrlCommand *)command;
- (void)setAutoBoostEnabled:(CDVInvokedUrlCommand *)command;
- (void)isAutoBoostEnabled:(CDVInvokedUrlCommand *)command;
- (void)setResultConfirmationResetOnNewBarcodeMs:(CDVInvokedUrlCommand *)command;
- (void)getResultConfirmationResetOnNewBarcodeMs:(CDVInvokedUrlCommand *)command;
- (void)setScanLayout:(CDVInvokedUrlCommand *)command;
- (void)getScanLayout:(CDVInvokedUrlCommand *)command;
- (void)setARUseGyroscope:(CDVInvokedUrlCommand *)command;
- (void)getARUseGyroscope:(CDVInvokedUrlCommand *)command;
- (void)setARHideOutsideScanArea:(CDVInvokedUrlCommand *)command;
- (void)getARHideOutsideScanArea:(CDVInvokedUrlCommand *)command;
- (void)setARCornerRadius:(CDVInvokedUrlCommand *)command;
- (void)getARCornerRadius:(CDVInvokedUrlCommand *)command;
- (void)setARScanLayoutAutoAccept:(CDVInvokedUrlCommand *)command;
- (void)getARScanLayoutAutoAccept:(CDVInvokedUrlCommand *)command;
- (void)setARScanLayoutTextInside:(CDVInvokedUrlCommand *)command;
- (void)getARScanLayoutTextInside:(CDVInvokedUrlCommand *)command;
- (void)setARLocationTransitionAcceleration:(CDVInvokedUrlCommand *)command;
- (void)getARLocationTransitionAcceleration:(CDVInvokedUrlCommand *)command;
- (void)setARLocationTransitionDeceleration:(CDVInvokedUrlCommand *)command;
- (void)getARLocationTransitionDeceleration:(CDVInvokedUrlCommand *)command;
- (void)setARAppearDurationMs:(CDVInvokedUrlCommand *)command;
- (void)getARAppearDurationMs:(CDVInvokedUrlCommand *)command;
- (void)setARAppearStartPercent:(CDVInvokedUrlCommand *)command;
- (void)getARAppearStartPercent:(CDVInvokedUrlCommand *)command;
- (void)setARAppearCurve:(CDVInvokedUrlCommand *)command;
- (void)getARAppearCurve:(CDVInvokedUrlCommand *)command;
- (void)setARRevealMaxSpeedPercent:(CDVInvokedUrlCommand *)command;
- (void)getARRevealMaxSpeedPercent:(CDVInvokedUrlCommand *)command;
- (void)setARGlideMaxJump:(CDVInvokedUrlCommand *)command;
- (void)getARGlideMaxJump:(CDVInvokedUrlCommand *)command;
- (void)setARSkipTrackedRegions:(CDVInvokedUrlCommand *)command;
- (void)getARSkipTrackedRegions:(CDVInvokedUrlCommand *)command;
- (void)setARSkipRefreshMs:(CDVInvokedUrlCommand *)command;
- (void)getARSkipRefreshMs:(CDVInvokedUrlCommand *)command;
- (void)setARSkipMaxResults:(CDVInvokedUrlCommand *)command;
- (void)getARSkipMaxResults:(CDVInvokedUrlCommand *)command;
- (void)setARSkipMaxSpeedPercent:(CDVInvokedUrlCommand *)command;
- (void)getARSkipMaxSpeedPercent:(CDVInvokedUrlCommand *)command;
- (void)setARSkipLookWhileMoving:(CDVInvokedUrlCommand *)command;
- (void)getARSkipLookWhileMoving:(CDVInvokedUrlCommand *)command;
- (void)setARShowSkippedShade:(CDVInvokedUrlCommand *)command;
- (void)getARShowSkippedShade:(CDVInvokedUrlCommand *)command;
- (void)setARPredictionMaxMs:(CDVInvokedUrlCommand *)command;
- (void)getARPredictionMaxMs:(CDVInvokedUrlCommand *)command;
- (void)setARDecodingTimeoutMs:(CDVInvokedUrlCommand *)command;
- (void)getARDecodingTimeoutMs:(CDVInvokedUrlCommand *)command;
- (void)setQrEffort:(CDVInvokedUrlCommand *)command;
- (void)getQrEffort:(CDVInvokedUrlCommand *)command;
- (void)setQrSmartGrid:(CDVInvokedUrlCommand *)command;
- (void)getQrSmartGrid:(CDVInvokedUrlCommand *)command;
- (void)setQrDeblur:(CDVInvokedUrlCommand *)command;
- (void)getQrDeblur:(CDVInvokedUrlCommand *)command;
- (void)setDatamatrixEffort:(CDVInvokedUrlCommand *)command;
- (void)getDatamatrixEffort:(CDVInvokedUrlCommand *)command;
- (void)setDatamatrixSmartGrid:(CDVInvokedUrlCommand *)command;
- (void)getDatamatrixSmartGrid:(CDVInvokedUrlCommand *)command;
- (void)setDatamatrixDeblur:(CDVInvokedUrlCommand *)command;
- (void)getDatamatrixDeblur:(CDVInvokedUrlCommand *)command;
- (void)setPdf417Effort:(CDVInvokedUrlCommand *)command;
- (void)getPdf417Effort:(CDVInvokedUrlCommand *)command;
- (void)setPdf417Deblur:(CDVInvokedUrlCommand *)command;
- (void)getPdf417Deblur:(CDVInvokedUrlCommand *)command;
- (void)setAztecSmartGrid:(CDVInvokedUrlCommand *)command;
- (void)getAztecSmartGrid:(CDVInvokedUrlCommand *)command;
- (void)setAztecDeblur:(CDVInvokedUrlCommand *)command;
- (void)getAztecDeblur:(CDVInvokedUrlCommand *)command;
- (void)setCode128Deblur:(CDVInvokedUrlCommand *)command;
- (void)getCode128Deblur:(CDVInvokedUrlCommand *)command;
- (void)setDecodingTimeoutMs:(CDVInvokedUrlCommand *)command;
- (void)getDecodingTimeoutMs:(CDVInvokedUrlCommand *)command;
- (void)checkScanLayout:(CDVInvokedUrlCommand *)command;
- (void)resetScanLayout:(CDVInvokedUrlCommand *)command;
- (void)acceptScanLayout:(CDVInvokedUrlCommand *)command;
- (void)configureScanLayoutButtons:(CDVInvokedUrlCommand *)command;
- (void)setRoiExposureMetering:(CDVInvokedUrlCommand *)command;
- (void)setOcrTextLanguages:(CDVInvokedUrlCommand *)command;
- (void)addMLModelFile:(CDVInvokedUrlCommand *)command;
- (void)addMLModelData:(CDVInvokedUrlCommand *)command;
- (void)addMLModelFolder:(CDVInvokedUrlCommand *)command;
- (void)setMLModel:(CDVInvokedUrlCommand *)command;
- (void)setMLModelByName:(CDVInvokedUrlCommand *)command;
- (void)getOcrTextLanguages:(CDVInvokedUrlCommand *)command;
- (void)getAvailableTextLanguages:(CDVInvokedUrlCommand *)command;
- (void)getMLModelCount:(CDVInvokedUrlCommand *)command;
- (void)getMLModelInfo:(CDVInvokedUrlCommand *)command;
- (void)getMLModel:(CDVInvokedUrlCommand *)command;
- (void)setBarcodeTypeDecodingMethod:(CDVInvokedUrlCommand *)command;
- (void)getBarcodeTypeDecodingMethod:(CDVInvokedUrlCommand *)command;
- (void)setCustomOptionString:(CDVInvokedUrlCommand *)command;
- (void)getCustomOptionString:(CDVInvokedUrlCommand *)command;
- (void)setGlobalOption:(CDVInvokedUrlCommand *)command;
- (void)getGlobalOption:(CDVInvokedUrlCommand *)command;
- (void)addMLModelAsset:(CDVInvokedUrlCommand *)command;
- (void)addMLModelAssets:(CDVInvokedUrlCommand *)command;
@end

// BarkoderResult delegate
@interface BarkoderScanner() <BarkoderResultDelegate>

@end

// Result delegate of one scanImage call, so that call gets its own result
// and camera scanning (startScanning) keeps its callback
@interface BarkoderImageScanResultDelegate : NSObject <BarkoderResultDelegate>

@property (nonatomic, copy) void (^completion)(NSArray<DecoderResult *> * _Nonnull decoderResults, NSArray<UIImage *> * _Nullable thumbnails, UIImage * _Nullable image);

@end

@implementation BarkoderImageScanResultDelegate

- (void)scanningFinished:(NSArray<DecoderResult *> * _Nonnull)decoderResults thumbnails:(NSArray<UIImage *> * _Nullable)thumbnails image:(UIImage * _Nullable)image {
    if (self.completion) {
        self.completion(decoderResults, thumbnails, image);
    }
}

@end

@implementation BarkoderScanner

BarkoderView *barkoderView;
NSString *licenseKey;

NSString *resultCallbackId;
CDVPluginResult* pluginResult = nil;

- (void)initialize:(CDVInvokedUrlCommand*)command {
  CGFloat width  = [[command.arguments objectAtIndex:0] doubleValue];
  CGFloat height = [[command.arguments objectAtIndex:1] doubleValue];
  CGFloat x      = [[command.arguments objectAtIndex:2] doubleValue];
  CGFloat y      = [[command.arguments objectAtIndex:3] doubleValue];
  CGRect frame = CGRectMake(x, y, width, height);
  
  __weak __typeof(self) weakSelf = self;
  [self.commandDelegate runInBackground:^{
    dispatch_async(dispatch_get_main_queue(), ^{
      __typeof(self) strongSelf = weakSelf;
      if (!strongSelf) { return; }
      
      barkoderView = [[BarkoderView alloc] initWithFrame:frame];
      [barkoderView setUserInteractionEnabled:NO];
      [strongSelf createBarkoderConfig];
      [strongSelf.webView.superview addSubview:barkoderView];
      
      [strongSelf callbackSuccessMessage:command message:@"barkoderView initialized"];
    });
  }];
}

- (void)createBarkoderConfig {
    // In order to perform scanning, config property need to be set before
    // If license key is not valid you will receive results with asterisks inside
    barkoderView.config = [[BarkoderConfig alloc] initWithLicenseKey:licenseKey licenseCheckHandler:^(LicenseCheckResult * _Nonnull licenseResult) {
        NSLog(@"License Info: %@", [Config getLicenseInfo]);
    }];
}

- (void)registerWithLicenseKey:(CDVInvokedUrlCommand*)command {
    NSString* licenseKeyVar = [command.arguments objectAtIndex:0];
    
    licenseKey = licenseKeyVar;
    
    NSString *licenseKeyValue = [NSString stringWithFormat:@"licenseKey: %@", licenseKey];
    [self callbackSuccessMessage:command message:licenseKeyValue];
}

- (void)scanningFinished:(NSArray<DecoderResult *> * _Nonnull)decoderResults thumbnails:(NSArray<UIImage *> * _Nullable)thumbnails image:(UIImage * _Nullable)image {
    dispatch_async(dispatch_get_main_queue(), ^{
        NSDictionary *barkoderResultsToJSON = [self barkoderResultsToJson:decoderResults thumbnails:thumbnails image:image];
        pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsDictionary:barkoderResultsToJSON];
        if (![barkoderView.config closeSessionOnResultEnabled]) {
            [pluginResult setKeepCallbackAsBool:YES];
        }
        [self.commandDelegate sendPluginResult:pluginResult callbackId:resultCallbackId];
    });
}

- (void)callbackSuccess:(CDVInvokedUrlCommand*)command {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

- (void)callbackSuccessMessage:(CDVInvokedUrlCommand*)command message:(NSString*)message {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsString:message];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

- (void)callbackSuccessBoolean:(CDVInvokedUrlCommand*)command boolean:(BOOL)boolean {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsBool:boolean];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

- (void)callbackSuccessDouble:(CDVInvokedUrlCommand*)command value:(float)value {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsDouble:value];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

- (void)callbackSuccessInt:(CDVInvokedUrlCommand*)command value:(int)value {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsInt:value];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

- (void)callbackErrorMessage:(CDVInvokedUrlCommand*)command message:(NSString*)message {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_ERROR messageAsString:message];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

// MARK: - Setters

- (void)setZoomFactor:(CDVInvokedUrlCommand*)command {
    float zoomFactor = [[command.arguments objectAtIndex:0 ] floatValue];
    [barkoderView setZoomFactor:zoomFactor];
    
    [self callbackSuccess:command];
}

- (void)setFlashEnabled:(CDVInvokedUrlCommand*)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    [barkoderView setFlash:enabled];
    
    [self callbackSuccess:command];
}

- (void)setPreviewMirrored:(CDVInvokedUrlCommand*)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.previewMirrored = enabled;

    [self callbackSuccess:command];
}

- (void)startCamera:(CDVInvokedUrlCommand*)command {
    [barkoderView startCamera];
    
    [self callbackSuccess:command];
}

- (void)startScanning:(CDVInvokedUrlCommand*)command {
  __weak __typeof(self) weakSelf = self;
  [self.commandDelegate runInBackground:^{
    __typeof(self) strongSelf = weakSelf;
    if (!strongSelf) { return; }
    
    dispatch_async(dispatch_get_main_queue(), ^{
      NSError *error = nil;
      resultCallbackId = command.callbackId;
      [barkoderView startScanning:strongSelf error:&error];
      [barkoderView setUserInteractionEnabled:YES];
    });
  }];
}

- (void)stopScanning:(CDVInvokedUrlCommand*)command {
  __weak __typeof(self) weakSelf = self;
  [self.commandDelegate runInBackground:^{
    __typeof(self) strongSelf = weakSelf;
    if (!strongSelf) { return; }
    
    dispatch_async(dispatch_get_main_queue(), ^{
      [barkoderView stopScanning];
      [barkoderView setUserInteractionEnabled:NO];
      [strongSelf callbackSuccess:command];
    });
  }];
}

- (void)pauseScanning:(CDVInvokedUrlCommand*)command {
    [barkoderView pauseScanning];
    
    [self callbackSuccess:command];
}

- (void)freezeScanning:(CDVInvokedUrlCommand*)command {
    [barkoderView freezeScanning];
    
    [self callbackSuccess:command];
}

- (void)unfreezeScanning:(CDVInvokedUrlCommand*)command {
    [barkoderView unfreezeScanning];
    
    [self callbackSuccess:command];
}

- (void)captureImage:(CDVInvokedUrlCommand*)command {
    [barkoderView captureImage];
    
    [self callbackSuccess:command];
}

- (void)scanImage:(CDVInvokedUrlCommand*)command {
  //    dispatch_async(dispatch_get_main_queue(), ^{

  NSString* base64Image = [command.arguments objectAtIndex:0];
  
  if (!base64Image || ![base64Image isKindOfClass:[NSString class]]) {
    return;
  }
  
  NSData *imageData = [[NSData alloc] initWithBase64EncodedString:base64Image options:NSDataBase64DecodingIgnoreUnknownCharacters];
  if (!imageData) {
    return;
  }
  
  UIImage *image = [UIImage imageWithData:imageData];
  if (!image) {
    return;
  }
  
  if (!barkoderView.config) {
    return;
  }
  
  // The helper holds the delegate until it reports the result
  BarkoderImageScanResultDelegate *imageResultDelegate = [[BarkoderImageScanResultDelegate alloc] init];
  imageResultDelegate.completion = ^(NSArray<DecoderResult *> * _Nonnull decoderResults, NSArray<UIImage *> * _Nullable thumbnails, UIImage * _Nullable resultImage) {
    NSDictionary *barkoderResultsToJSON = [self barkoderResultsToJson:decoderResults thumbnails:thumbnails image:resultImage];
    CDVPluginResult *imageScanResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsDictionary:barkoderResultsToJSON];
    [self.commandDelegate sendPluginResult:imageScanResult callbackId:command.callbackId];
  };

  [BarkoderHelper scanImage:image bkdConfig:barkoderView.config resultDelegate:imageResultDelegate];
  
  //    });
}

- (void)setLocationLineColor:(CDVInvokedUrlCommand *)command {
    NSString* hexColor = [command.arguments objectAtIndex:0];
    
    [barkoderView.config setLocationLineColor:[self colorWithHexString:hexColor command:command]];
    
    [self callbackSuccess:command];
}

- (void)setLocationLineWidth:(CDVInvokedUrlCommand *)command {
    float lineWidth = [[command.arguments objectAtIndex:0] floatValue];
    
    [barkoderView.config setLocationLineWidth:lineWidth];
    
    [self callbackSuccess:command];
}

- (void)setRoiLineColor:(CDVInvokedUrlCommand*)command {
    NSString* hexColor = [command.arguments objectAtIndex:0];
    
    [barkoderView.config setRoiLineColor:[self colorWithHexString:hexColor command:command]];
    
    [self callbackSuccess:command];
}

- (void)setRoiLineWidth:(CDVInvokedUrlCommand *)command {
    float lineWidth = [[command.arguments objectAtIndex:0] floatValue];
    
    [barkoderView.config setRoiLineWidth:lineWidth];
    
    [self callbackSuccess:command];
}

- (void)setRoiOverlayBackgroundColor:(CDVInvokedUrlCommand *)command {
    NSString* hexColor = [command.arguments objectAtIndex:0];
    
    [barkoderView.config setRoiOverlayBackgroundColor:[self colorWithHexString:hexColor command:command]];
    
    [self callbackSuccess:command];
}

- (void)setCloseSessionOnResultEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setCloseSessionOnResultEnabled:enabled];
    
    [self callbackSuccess:command];
}

- (void)setImageResultEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setImageResultEnabled:enabled];
    
    [self callbackSuccess:command];
}

- (void)setLocationInImageResultEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setLocationInImageResultEnabled:enabled];
    
    [self callbackSuccess:command];
}

- (void)setRegionOfInterest:(CDVInvokedUrlCommand*)command {
    CGFloat left = [[command.arguments objectAtIndex:0 ] floatValue];
    CGFloat top = [[command.arguments objectAtIndex:1 ] floatValue];
    CGFloat width = [[command.arguments objectAtIndex:2 ] floatValue];
    CGFloat height = [[command.arguments objectAtIndex:3 ] floatValue];
    
    CGRect roi = CGRectMake(left, top, width, height);
    
    @try {
        NSError *error = nil;
        [barkoderView.config setRegionOfInterest:roi error:&error];
        [self callbackSuccess:command];
    } @catch (NSException *exception) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:ROI_NOT_SET]];
    }
}

- (void)setThreadsLimit:(CDVInvokedUrlCommand *)command {
    int threadsLimit = [[command.arguments objectAtIndex:0] intValue];
    
    @try {
        NSError *error = nil;
        [barkoderView.config setThreadsLimit:threadsLimit error:&error];
        
        [self callbackSuccess:command];
    }
    @catch (NSException *exception) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:THREADS_LIMIT_NOT_SET]];
    }
}

- (void)setLocationInPreviewEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setLocationInPreviewEnabled:enabled];
    
    [self callbackSuccess:command];
}

- (void)setPinchToZoomEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setPinchToZoomEnabled:enabled];
    
    [self callbackSuccess:command];
}

- (void)setRegionOfInterestVisible:(CDVInvokedUrlCommand *)command {
    BOOL regionOfInterestVisible = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setRegionOfInterestVisible:regionOfInterestVisible];
    
    [self callbackSuccess:command];
}

- (void)setBarkoderResolution:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    BarkoderResolution barkoderResolution = (BarkoderResolution) index;
    
    if (barkoderResolution == BarkoderResolutionHD || barkoderResolution == BarkoderResolutionFHD || barkoderResolution ==  BarkoderResolutionUHD) { // HD = 0, FHD = 1, UHD = 2
        [barkoderView.config setBarkoderResolution:barkoderResolution];
        
        [self callbackSuccess:command];
    } else {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:INVALID_RESOLUTION]];
    }
}

- (void)setRoiCenterMark:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    BarkoderRoiCenterMark roiCenterMark = (BarkoderRoiCenterMark) index;
    
    if (roiCenterMark == BarkoderRoiCenterMarkNone || roiCenterMark == BarkoderRoiCenterMarkCrosshair || roiCenterMark == BarkoderRoiCenterMarkPoint) { // none = 0, crosshair = 1, point = 2
        [barkoderView.config setRoiCenterMark:roiCenterMark];
        
        [self callbackSuccess:command];
    }
}

- (void)setBeepOnSuccessEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setBeepOnSuccessEnabled:enabled];
    
    [self callbackSuccess:command];
}

- (void)setVibrateOnSuccessEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setVibrateOnSuccessEnabled:enabled];
    
    [self callbackSuccess:command];
}

- (void)showLogMessages:(CDVInvokedUrlCommand *)command {
    BOOL show = [[command.arguments objectAtIndex:0] boolValue];
    
    // TODO: - Logic about log messages
    
    [self callbackSuccess:command];
}

- (void)setBarcodeTypeLengthRange:(CDVInvokedUrlCommand*)command {
    int typeRawValue = [[command.arguments objectAtIndex:0 ] intValue];
    int min = [[command.arguments objectAtIndex:1 ] intValue];
    int max = [[command.arguments objectAtIndex:2 ] intValue];
    
    Config *decoderConfig = barkoderView.config.decoderConfig;
    
    // The range is set on the view's decoder config, so it applies to scanning
    SpecificConfig *specificConfig = nil;
    switch ((DecoderType)typeRawValue) {
        case Code128:
            specificConfig = decoderConfig.code128;
            break;
        case Code93:
            specificConfig = decoderConfig.code93;
            break;
        case Code39:
            specificConfig = decoderConfig.code39;
            break;
        case Code11:
            specificConfig = decoderConfig.code11;
            break;
        case Msi:
            specificConfig = decoderConfig.msi;
            break;
        case Codabar:
            specificConfig = decoderConfig.codabar;
            break;
        case Pharmacode:
            specificConfig = decoderConfig.pharmacode;
            break;
        case PharmacodeTwoTrack:
            specificConfig = decoderConfig.pharmacodeTwoTrack;
            break;
        default:
            [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_SUPPORTED]];
            return;
    }
    
    if ([specificConfig setLengthRangeWithMinimum:min maximum:max] == 0) {
        [self callbackSuccess:command];
    } else {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:LENGTH_RANGE_NOT_VALID]];
    }
}

- (void)setEncodingCharacterSet:(CDVInvokedUrlCommand *)command {
    NSString* characterSet = [command.arguments objectAtIndex:0];
    
    barkoderView.config.decoderConfig.encodingCharacterSet = characterSet;
    
    [self callbackSuccess:command];
}

- (void)setDecodingSpeed:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    DecodingSpeed decodingSpeed = (DecodingSpeed) index;
    
  if (decodingSpeed == Fast || decodingSpeed == Normal || decodingSpeed == Slow || decodingSpeed == Rigorous) { // Fast = 0, Normal = 1, Slow = 2, Rigorous = 3
        barkoderView.config.decoderConfig.decodingSpeed = decodingSpeed;
        
        [self callbackSuccess:command];
    }
}

- (void)setFormattingType:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    Formatting formatting = (Formatting) index;
    
  if (formatting == Disabled || formatting == Automatic || formatting == GS1 || formatting == AAMVA || formatting == SADL || formatting == BCBP) { // Disabled = 0, Automatic = 1, GS1 = 2, AAMVA = 3, SADL = 4, BCBP = 5
        barkoderView.config.decoderConfig.formatting = formatting;
        
        [self callbackSuccess:command];
    }
}

- (void)setCode11ChecksumType:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    Code11Checksum code11Checksum = (Code11Checksum) index;
    
    if (code11Checksum == Code11_Checksum_Disabled || code11Checksum == Code11_Checksum_Single || code11Checksum == Code11_Checksum_Double) { // Disabled = 0, Single = 1, Double = 2
        barkoderView.config.decoderConfig.code11.checksum = code11Checksum;
        
        [self callbackSuccess:command];
    }
}

- (void)setMsiChecksumType:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    MsiChecksum msiChecksum = (MsiChecksum) index;
    
    if (msiChecksum == Msi_Checksum_Disabled ||
        msiChecksum == Msi_Checksum_Mod10 ||
        msiChecksum == Msi_Checksum_Mod11 ||
        msiChecksum == Msi_Checksum_Mod1010 ||
        msiChecksum == Msi_Checksum_Mod1110 ||
        msiChecksum == Msi_Checksum_Mod11IBM ||
        msiChecksum == Msi_Checksum_Mod1110IBM) { // Disabled = 0, Mod10 = 1, Mod11 = 2, Mod1010 = 3, Mod1110 = 4, Mod11IBM = 5, Mod1110IBM = 6
        
        barkoderView.config.decoderConfig.msi.checksum = msiChecksum;
        
        [self callbackSuccess:command];
    }
}

- (void)setCode39ChecksumType:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    Code39Checksum code39Checksum = (Code39Checksum) index;
    
    if (code39Checksum == Code39_Checksum_Disabled || code39Checksum == Code39_Checksum_Enabled) { // Disabled = 0, Enabled = 1
        barkoderView.config.decoderConfig.code39.checksum = code39Checksum;
        
        [self callbackSuccess:command];
    }
}

- (void)setBarcodeTypeEnabled:(CDVInvokedUrlCommand*)command {
    int typeRawValue = [[command.arguments objectAtIndex:0 ] intValue];
    BOOL enabled = [[command.arguments objectAtIndex:1 ] boolValue];
    
    Config *decoderConfig = barkoderView.config.decoderConfig;
    DecoderType decoderType = (DecoderType) typeRawValue;
    SpecificConfig *specificConfig = [[SpecificConfig alloc] initWithDecoderType:decoderType];
    
    if (!specificConfig) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_FOUNDED]];
        return;
    }
    
    switch ([specificConfig decoderType]) {
        case Aztec:
            decoderConfig.aztec.enabled = enabled;
            break;
        case AztecCompact:
            decoderConfig.aztecCompact.enabled = enabled;
            break;
        case QR:
            decoderConfig.qr.enabled = enabled;
            break;
        case QRMicro:
            decoderConfig.qrMicro.enabled = enabled;
            break;
        case Code128:
            decoderConfig.code128.enabled = enabled;
            break;
        case Code93:
            decoderConfig.code93.enabled = enabled;
            break;
        case Code39:
            decoderConfig.code39.enabled = enabled;
            break;
        case Codabar:
            decoderConfig.codabar.enabled = enabled;
            break;
        case Code11:
            decoderConfig.code11.enabled = enabled;
            break;
        case Msi:
            decoderConfig.msi.enabled = enabled;
            break;
        case UpcA:
            decoderConfig.upcA.enabled = enabled;
            break;
        case UpcE:
            decoderConfig.upcE.enabled = enabled;
            break;
        case UpcE1:
            decoderConfig.upcE1.enabled = enabled;
            break;
        case Ean13:
            decoderConfig.ean13.enabled = enabled;
            break;
        case Ean8:
            decoderConfig.ean8.enabled = enabled;
            break;
        case PDF417:
            decoderConfig.PDF417.enabled = enabled;
            break;
        case PDF417Micro:
            decoderConfig.PDF417Micro.enabled = enabled;
            break;
        case Datamatrix:
            decoderConfig.datamatrix.enabled = enabled;
            break;
        case Code25:
            decoderConfig.code25.enabled = enabled;
            break;
        case Interleaved25:
            decoderConfig.interleaved25.enabled = enabled;
            break;
        case ITF14:
            decoderConfig.itf14.enabled = enabled;
            break;
        case IATA25:
            decoderConfig.iata25.enabled = enabled;
            break;
        case Matrix25:
            decoderConfig.matrix25.enabled = enabled;
            break;
        case Datalogic25:
            decoderConfig.datalogic25.enabled = enabled;
            break;
        case COOP25:
            decoderConfig.coop25.enabled = enabled;
            break;
        case Code32:
            decoderConfig.code32.enabled = enabled;
            break;
        case Telepen:
            decoderConfig.telepen.enabled = enabled;
            break;
        case Dotcode:
            decoderConfig.dotcode.enabled = enabled;
            break;
        case IDDocument:
            decoderConfig.idDocument.enabled = enabled;
            break;
        case Databar14:
            decoderConfig.databar14.enabled = enabled;
            break;
        case DatabarLimited:
            decoderConfig.databarLimited.enabled = enabled;
            break;
        case DatabarExpanded:
            decoderConfig.databarExpanded.enabled = enabled;
            break;
        case PostalIMB:
            decoderConfig.postalIMB.enabled = enabled;
            break;
        case Postnet:
            decoderConfig.postnet.enabled = enabled;
            break;
        case Planet:
            decoderConfig.planet.enabled = enabled;
            break;
        case AustralianPost:
            decoderConfig.australianPost.enabled = enabled;
            break;
        case RoyalMail:
            decoderConfig.royalMail.enabled = enabled;
            break;
        case KIX:
            decoderConfig.kix.enabled = enabled;
            break;
        case JapanesePost:
            decoderConfig.japanesePost.enabled = enabled;
            break;
        case MaxiCode:
            decoderConfig.maxiCode.enabled = enabled;
            break;
        case OCRText:
            decoderConfig.ocrText.enabled = enabled;
            break;
        case RMQR:
            decoderConfig.rmqr.enabled = enabled;
            break;
        case Pharmacode:
            decoderConfig.pharmacode.enabled = enabled;
            break;
        case PharmacodeTwoTrack:
            decoderConfig.pharmacodeTwoTrack.enabled = enabled;
            break;
        case UPU4State:
            decoderConfig.upu4State.enabled = enabled;
            break;
        case CanadaPost:
            decoderConfig.canadaPost.enabled = enabled;
            break;
        case HanXin:
            decoderConfig.hanXin.enabled = enabled;
            break;
        case Mailmark:
            decoderConfig.mailmark.enabled = enabled;
            break;
        case CEPNet:
            decoderConfig.cepnet.enabled = enabled;
            break;
        default:
            [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_FOUNDED]];
    }
    
    [self callbackSuccess:command];
}

- (void)setMulticodeCachingEnabled:(CDVInvokedUrlCommand *)command {
    BOOL multicodeCachingEnabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setMulticodeCachingEnabled:multicodeCachingEnabled];
    
    [self callbackSuccess:command];
}

- (void)setMulticodeCachingDuration:(CDVInvokedUrlCommand *)command {
    int multicodeCachingDuration = [[command.arguments objectAtIndex:0] intValue];
    
    [barkoderView.config setMulticodeCachingDuration:multicodeCachingDuration];
    
    [self callbackSuccess:command];
}

- (void)setMaximumResultsCount:(CDVInvokedUrlCommand *)command {
    int index = [[command.arguments objectAtIndex:0] intValue];
    
    barkoderView.config.decoderConfig.maximumResultsCount = index;
    
    [self callbackSuccess:command];
}

- (void)setBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    [barkoderView.config setBarcodeThumbnailOnResult:enabled];
    
    [self callbackSuccess:command];
}

- (void)setThresholdBetweenDuplicatesScans:(CDVInvokedUrlCommand *)command {
    int thresholdBetweenDuplicatesScans = [[command.arguments objectAtIndex:0] intValue];
    
    barkoderView.config.thresholdBetweenDuplicatesScans = thresholdBetweenDuplicatesScans;
    
    [self callbackSuccess:command];
}

- (void)setResultConfirmationCount:(CDVInvokedUrlCommand *)command {
    int resultConfirmationCount = [[command.arguments objectAtIndex:0] intValue];
    
    barkoderView.config.resultConfirmationCount = resultConfirmationCount;
    
    [self callbackSuccess:command];
}

- (void)setResultConfirmationTimeoutMs:(CDVInvokedUrlCommand *)command {
    int resultConfirmationTimeoutMs = [[command.arguments objectAtIndex:0] intValue];
    
    barkoderView.config.resultConfirmationTimeoutMs = resultConfirmationTimeoutMs;
    
    [self callbackSuccess:command];
}

- (void)setResultConfirmationMinDurationMs:(CDVInvokedUrlCommand *)command {
    int resultConfirmationMinDurationMs = [[command.arguments objectAtIndex:0] intValue];
    
    barkoderView.config.resultConfirmationMinDurationMs = resultConfirmationMinDurationMs;
    
    [self callbackSuccess:command];
}

- (void)setUpcEanDeblurEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    barkoderView.config.decoderConfig.upcEanDeblur = enabled;
    
    [self callbackSuccess:command];
}

- (void)setMisshaped1DEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    barkoderView.config.decoderConfig.enableMisshaped1D = enabled;
    
    [self callbackSuccess:command];
}

- (void)setEnableVINRestrictions:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    barkoderView.config.decoderConfig.enableVINRestrictions = enabled;
    
    [self callbackSuccess:command];
}

- (void)setDatamatrixDpmModeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    barkoderView.config.decoderConfig.datamatrix.dpmMode = enabled ? 1 : 0;
    
    [self callbackSuccess:command];
}

- (void)setQrDpmModeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    barkoderView.config.decoderConfig.qr.dpmMode = enabled ? 1 : 0;
    
    [self callbackSuccess:command];
}

- (void)setQrMicroDpmModeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    barkoderView.config.decoderConfig.qrMicro.dpmMode = enabled ? 1 : 0;
    
    [self callbackSuccess:command];
}

- (void)setQrMultiPartMergeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    
    barkoderView.config.decoderConfig.qr.multiPartMerge = enabled;
    
    [self callbackSuccess:command];
}

- (void)configureBarkoder:(CDVInvokedUrlCommand *)command {
    NSMutableDictionary *barkoderConfigAsDictionary = [command.arguments objectAtIndex:0];
    BarkoderConfig *barkoderConfig = barkoderView.config;
    
    NSData *barkoderJsonData;
    
    // Changing values for colors from hexes to decimal values
    // Converting from Dictionary -> Data with utf8 encoding
    @try {
        NSString *colorHexCodeRoiLineColor = barkoderConfigAsDictionary[@"roiLineColor"];
        if (colorHexCodeRoiLineColor) {
            barkoderConfigAsDictionary[@"roiLineColor"] = [self parseColor:colorHexCodeRoiLineColor];
        }
        
        NSString *colorHexCodeLocationLineColor = barkoderConfigAsDictionary[@"locationLineColor"];
        if (colorHexCodeLocationLineColor) {
            barkoderConfigAsDictionary[@"locationLineColor"] = [self parseColor:colorHexCodeLocationLineColor];
        }
        
        NSString *colorHexCodeRoiOverlayBackgroundColor = barkoderConfigAsDictionary[@"roiOverlayBackgroundColor"];
        if (colorHexCodeRoiOverlayBackgroundColor) {
            barkoderConfigAsDictionary[@"roiOverlayBackgroundColor"] = [self parseColor:colorHexCodeRoiOverlayBackgroundColor];
        }

        NSString *colorHexCodeScanningIndicatorColor = barkoderConfigAsDictionary[@"scanningIndicatorColor"];
        if (colorHexCodeScanningIndicatorColor) {
            barkoderConfigAsDictionary[@"scanningIndicatorColor"] = [self parseColor:colorHexCodeScanningIndicatorColor];
        }
      
        NSString *colorHexCodeSelectedLocationColor = barkoderConfigAsDictionary[@"selectedLocationColor"];
        if (colorHexCodeSelectedLocationColor) {
            barkoderConfigAsDictionary[@"selectedLocationColor"] = [self parseColor:colorHexCodeSelectedLocationColor];
        }

        NSString *colorHexCodeNonSelectedLocationColor = barkoderConfigAsDictionary[@"nonSelectedLocationColor"];
        if (colorHexCodeNonSelectedLocationColor) {
            barkoderConfigAsDictionary[@"nonSelectedLocationColor"] = [self parseColor:colorHexCodeNonSelectedLocationColor];
        }

        NSString *colorHexCodeHeaderTextColorSelected = barkoderConfigAsDictionary[@"headerTextColorSelected"];
        if (colorHexCodeHeaderTextColorSelected) {
            barkoderConfigAsDictionary[@"headerTextColorSelected"] = [self parseColor:colorHexCodeHeaderTextColorSelected];
        }

        NSString *colorHexCodeHeaderTextColorNonSelected = barkoderConfigAsDictionary[@"headerTextColorNonSelected"];
        if (colorHexCodeHeaderTextColorNonSelected) {
            barkoderConfigAsDictionary[@"headerTextColorNonSelected"] = [self parseColor:colorHexCodeHeaderTextColorNonSelected];
        }
        
        NSArray *keys = @[
            @"aztec", @"aztecCompact", @"qr", @"qrMicro", @"code128", @"code93", @"code39",
            @"codabar", @"code11", @"msi", @"upcA", @"upcE", @"upcE1", @"ean13", @"ean8",
            @"pdf417", @"pdf417Micro", @"datamatrix",@"code25", @"interleaved25", @"itf14",
            @"iata25", @"matrix25", @"datalogic25", @"coop25", @"code32", @"telepen", @"dotcode",
            @"idDocument", @"databar14", @"databarLimited", @"databarExpanded",
            @"postalIMB", @"postnet", @"planet", @"australianPost", @"royalMail", @"kix", @"japanesePost", @"maxiCode", @"ocrText",
            @"rmqr", @"pharmacode", @"pharmacodeTwoTrack", @"upu4State", @"canadaPost", @"hanXin", @"mailmark", @"cepnet",
            @"minLength", @"maxLength", @"threadsLimit", @"roiX", @"roiY", @"roiWidth", @"roiHeight"
        ];
        NSArray *values = @[
            @"Aztec", @"Aztec Compact", @"QR", @"QR Micro", @"Code 128", @"Code 93", @"Code 39",
            @"Codabar", @"Code 11", @"MSI", @"Upc-A", @"Upc-E", @"Upc-E1", @"Ean-13", @"Ean-8",
            @"PDF 417", @"PDF 417 Micro", @"Datamatrix", @"Code 25", @"Interleaved 2 of 5", @"ITF 14",
            @"IATA 25", @"Matrix 25", @"Datalogic 25", @"COOP 25", @"Code 32", @"Telepen", @"Dotcode",
            @"ID Document", @"Databar 14", @"Databar Limited", @"Databar Expanded",
            @"Postal IMB", @"Postnet", @"Planet", @"Australian Post", @"Royal Mail", @"KIX", @"Japanese Post", @"MaxiCode", @"OCR Text",
            @"rMQR", @"Pharmacode", @"Pharmacode Two-Track", @"UPU 4-State", @"Canada Post", @"Han Xin", @"Mailmark", @"CEPNet",
            @"minimumLength", @"maximumLength", @"maxThreads", @"roi_x", @"roi_y", @"roi_w", @"roi_h"
        ];
        
        NSMutableDictionary *dictionary = [NSMutableDictionary dictionary];
        for (int i = 0; i < keys.count; i++) {
            [dictionary setObject:values[i] forKey:keys[i]];
        }
        
        NSError *error = nil;
        barkoderJsonData = [NSJSONSerialization dataWithJSONObject:[self renameConfigKeys:barkoderConfigAsDictionary sdkKeys:dictionary]
                                                           options:NSJSONWritingPrettyPrinted
                                                             error:&error];
        
    } @catch (NSException *exception) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARKODER_CONFIG_IS_NOT_VALID]];
        return;
    }
    
    [BarkoderHelper applyConfigSettingsFromJson:barkoderConfig jsonData:barkoderJsonData finished:^(BarkoderConfig * _Nullable config, NSError * _Nullable error) {
        if (error) {
            [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARKODER_CONFIG_IS_NOT_VALID]];
        }  else {
            dispatch_async(dispatch_get_main_queue(), ^{
                barkoderView.config = config;
            });
            [self callbackSuccess:command];
        }
    }];
    
}

// Renames the keys that equal a key of sdkKeys, at every level. A substring is never replaced ("qr" leaves
// "qrMicro" alone) and values are never touched, so a matchFilter or header text format stays as it was given
- (NSDictionary *)renameConfigKeys:(NSDictionary *)dictionary sdkKeys:(NSDictionary *)sdkKeys {
    NSMutableDictionary *renamed = [NSMutableDictionary dictionaryWithCapacity:dictionary.count];
    for (id key in dictionary) {
        id value = dictionary[key];
        id sdkKey = sdkKeys[key] ?: key;
        renamed[sdkKey] = [value isKindOfClass:[NSDictionary class]] ? [self renameConfigKeys:value sdkKeys:sdkKeys] : value;
    }
    return renamed;
}

- (void)setIdDocumentMasterChecksumEnabled:(CDVInvokedUrlCommand *)command {
  BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
  
  StandardChecksum masterChecksum = (StandardChecksum) enabled;
  
  if (masterChecksum == Checksum_Enabled || masterChecksum == Checksum_Disabled) {
    
    barkoderView.config.decoderConfig.idDocument.masterChecksum = masterChecksum;
    
    [self callbackSuccess:command];
  }
  
}

- (void)setUPCEexpandToUPCA:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.decoderConfig.upcE.expandToUPCA = enabled;
    [self callbackSuccess:command];
}

- (void)setUPCE1expandToUPCA:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.decoderConfig.upcE1.expandToUPCA = enabled;
    [self callbackSuccess:command];
}

- (void)setCustomOption:(CDVInvokedUrlCommand *)command {
    NSString *option = [command.arguments objectAtIndex:0];
    int value = [[command.arguments objectAtIndex:1] intValue];
    [barkoderView.config.decoderConfig setcustomOption:option value:value];
    [self callbackSuccess:command];
}

- (void)setCustomOptionGlobal:(CDVInvokedUrlCommand *)command {
    NSString *option = [command.arguments objectAtIndex:0];
    int value = [[command.arguments objectAtIndex:1] intValue];
    [Config setcustomOptionGlobal:option value:value];
    [self callbackSuccess:command];
}

- (void)setScanningIndicatorColor:(CDVInvokedUrlCommand *)command {
    NSString *hexColor = [command.arguments objectAtIndex:0];
    [barkoderView.config setScanningIndicatorColor:[self colorWithHexString:hexColor command:command]];
    [self callbackSuccess:command];
}

- (void)setScanningIndicatorWidth:(CDVInvokedUrlCommand *)command {
    CGFloat lineWidth = [[command.arguments objectAtIndex:0] floatValue];
    [barkoderView.config setScanningIndicatorWidth:lineWidth];
    [self callbackSuccess:command];
}

- (void)setScanningIndicatorAnimation:(CDVInvokedUrlCommand *)command {
    int animation = [[command.arguments objectAtIndex:0] intValue];
    [barkoderView.config setScanningIndicatorAnimation:animation];
    [self callbackSuccess:command];
}

- (void)setScanningIndicatorAlwaysVisible:(CDVInvokedUrlCommand *)command {
    BOOL alwaysVisible = [[command.arguments objectAtIndex:0] boolValue];
  [barkoderView.config setScanningIndicatorAlwaysVisible:alwaysVisible];
    [self callbackSuccess:command];
}

- (void)setDynamicExposure:(CDVInvokedUrlCommand *)command {
    int dynamicExposure = [[command.arguments objectAtIndex:0] intValue];
    [barkoderView setDynamicExposure:dynamicExposure];
    [self callbackSuccess:command];
}

- (void)setExposureCompensationSequence:(CDVInvokedUrlCommand *)command {
    NSArray<NSNumber *> *values = [command.arguments objectAtIndex:0];
    [barkoderView setExposureCompensationSequence:values];
    [self callbackSuccess:command];
}

- (void)setCentricFocusAndExposure:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    [barkoderView setCentricFocusAndExposure:enabled];
    [self callbackSuccess:command];
}

- (void)setEnableComposite:(CDVInvokedUrlCommand *)command {
    int enableComposite = [[command.arguments objectAtIndex:0] intValue];
    [barkoderView.config.decoderConfig setEnableComposite:enableComposite];
    [self callbackSuccess:command];
}

- (void)setVideoStabilization:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    [barkoderView setVideoStabilization:enabled];
    [self callbackSuccess:command];
}

- (void)setCamera:(CDVInvokedUrlCommand *)command {
  int index = [[command.arguments objectAtIndex:0] intValue];
  
  BarkoderCameraPosition barkoderCameraPosition = (BarkoderCameraPosition) index;
  
  if (barkoderCameraPosition == BarkoderCameraPositionBACK || barkoderCameraPosition == BarkoderCameraPositionFRONT) { // BACK = 0, FRONT = 1
    [barkoderView setCamera:barkoderCameraPosition];
    
    [self callbackSuccess:command];
  } else {
    [self callbackErrorMessage:command message:[self barkoderErorrMessage:INVALID_CAMERA_POSITION]];
  }
}

- (void)setShowDuplicatesLocations:(CDVInvokedUrlCommand *)command {
    BOOL value = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.showDuplicatesLocations = value;
    [self callbackSuccess:command];
}

- (void)setARMode:(CDVInvokedUrlCommand *)command {
    int value = [[command.arguments objectAtIndex:0] intValue];
    
    if (value < BarkoderARModeOff || value > BarkoderARModeMatchFilter) {
        return;
    }
    
    barkoderView.config.arConfig.arMode = (BarkoderARMode)value;
    [self callbackSuccess:command];
}

- (void)setARResultDisappearanceDelayMs:(CDVInvokedUrlCommand *)command {
    int value = [[command.arguments objectAtIndex:0] intValue];
    barkoderView.config.arConfig.resultDisappearanceDelayMs = value;
    [self callbackSuccess:command];
}

- (void)setARLocationTransitionSpeed:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.locationTransitionSpeed = value;
    [self callbackSuccess:command];
}

- (void)setAROverlayRefresh:(CDVInvokedUrlCommand *)command {
    int value = [[command.arguments objectAtIndex:0] intValue];
    
    if (value < BarkoderAROverlayRefreshSmooth || value > BarkoderAROverlayRefreshNormal) {
        return;
    }

    barkoderView.config.arConfig.overlayRefresh = (BarkoderAROverlayRefresh)value;
    [self callbackSuccess:command];
}

- (void)setARSelectedLocationColor:(CDVInvokedUrlCommand *)command {
    NSString *hex = [command.arguments objectAtIndex:0];
    barkoderView.config.arConfig.selectedLocationColor = [self colorWithHexString:hex command:command];
    [self callbackSuccess:command];
}

- (void)setARNonSelectedLocationColor:(CDVInvokedUrlCommand *)command {
    NSString *hex = [command.arguments objectAtIndex:0];
    barkoderView.config.arConfig.nonSelectedLocationColor = [self colorWithHexString:hex command:command];
    [self callbackSuccess:command];
}

- (void)setARSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.selectedLocationLineWidth = value;
    [self callbackSuccess:command];
}

- (void)setARNonSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.nonSelectedLocationLineWidth = value;
    [self callbackSuccess:command];
}

- (void)setARLocationType:(CDVInvokedUrlCommand *)command {
    int value = [[command.arguments objectAtIndex:0] intValue];
    
    if (value < BarkoderARLocationTypeNone || value > BarkoderARLocationTypeBoundingBox) {
        return;
    }

    barkoderView.config.arConfig.locationType = (BarkoderARLocationType)value;
    [self callbackSuccess:command];
}

- (void)setARDoubleTapToFreezeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.arConfig.doubleTapToFreezeEnabled = enabled;
    [self callbackSuccess:command];
}

- (void)setARImageResultEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.arConfig.imageResultEnabled = enabled;
    [self callbackSuccess:command];
}

- (void)setARBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.arConfig.barcodeThumbnailOnResult = enabled;
    [self callbackSuccess:command];
}

- (void)setARResultLimit:(CDVInvokedUrlCommand *)command {
    int value = [[command.arguments objectAtIndex:0] intValue];
    barkoderView.config.arConfig.resultLimit = value;
    [self callbackSuccess:command];
}

- (void)setARContinueScanningOnLimit:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.arConfig.continueScanningOnLimit = enabled;
    [self callbackSuccess:command];
}

- (void)setAREmitResultsAtSessionEndOnly:(CDVInvokedUrlCommand *)command {
    BOOL enabled = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.arConfig.emitResultsAtSessionEndOnly = enabled;
    [self callbackSuccess:command];
}

- (void)setARHeaderHeight:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.headerHeight = value;
    [self callbackSuccess:command];
}

- (void)setARHeaderShowMode:(CDVInvokedUrlCommand *)command {
    int value = [[command.arguments objectAtIndex:0] intValue];
    
    if (value < BarkoderARHeaderShowModeNever || value > BarkoderARHeaderShowModeOnSelected) {
        return;
    }

    barkoderView.config.arConfig.headerShowMode = (BarkoderARHeaderShowMode)value;
    [self callbackSuccess:command];
}

- (void)setARHeaderMaxTextHeight:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.headerMaxTextHeight = value;
    [self callbackSuccess:command];
}

- (void)setARHeaderMinTextHeight:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.headerMinTextHeight = value;
    [self callbackSuccess:command];
}

- (void)setARHeaderTextColorSelected:(CDVInvokedUrlCommand *)command {
    NSString *hex = [command.arguments objectAtIndex:0];
    barkoderView.config.arConfig.headerTextColorSelected = [self colorWithHexString:hex command:command];
    [self callbackSuccess:command];
}

- (void)setARHeaderTextColorNonSelected:(CDVInvokedUrlCommand *)command {
    NSString *hex = [command.arguments objectAtIndex:0];
    barkoderView.config.arConfig.headerTextColorNonSelected = [self colorWithHexString:hex command:command];
    [self callbackSuccess:command];
}

- (void)setARHeaderHorizontalTextMargin:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.headerHorizontalTextMargin = value;
    [self callbackSuccess:command];
}

- (void)setARHeaderVerticalTextMargin:(CDVInvokedUrlCommand *)command {
    float value = [[command.arguments objectAtIndex:0] floatValue];
    barkoderView.config.arConfig.headerVerticalTextMargin = value;
    [self callbackSuccess:command];
}

- (void)setARHeaderTextFormat:(CDVInvokedUrlCommand *)command {
    NSString *value = [command.arguments objectAtIndex:0];
    barkoderView.config.arConfig.headerTextFormat = value;
    [self callbackSuccess:command];
}

- (void)setARReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command {
    BOOL value = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.arConfig.returnOnlyMatchedResults = value;
    [self callbackSuccess:command];
}

- (void)setARDisplayOnlyMatchedResults:(CDVInvokedUrlCommand *)command {
    BOOL value = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.arConfig.displayOnlyMatchedResults = value;
    [self callbackSuccess:command];
}

- (void)configureCloseButton:(CDVInvokedUrlCommand*)command {
  BOOL visible = [[command.arguments objectAtIndex:0] boolValue];
  CGFloat positionX = (CGFloat)[[command.arguments objectAtIndex:1] doubleValue];
  CGFloat positionY = (CGFloat)[[command.arguments objectAtIndex:2] doubleValue];
  NSValue *position = [NSValue valueWithCGPoint:CGPointMake(positionX, positionY)];
  NSNumber *iconSize = [command.arguments objectAtIndex:3];
  NSString *tintHexString = [command.arguments objectAtIndex:4];
  UIColor *tintColor = [self colorFromHexOrNil:tintHexString];
  NSString *backgroundHexString = [command.arguments objectAtIndex:5];
  UIColor *backgroundColor = [self colorFromHexOrNil:backgroundHexString];
  NSNumber *cornerRadius = [command.arguments objectAtIndex:6];
  NSNumber *padding = [command.arguments objectAtIndex:7];
  NSNumber *useCustomIconNum = ([command.arguments objectAtIndex:8] == (id)[NSNull null])
  ? nil
  : @([[command.arguments objectAtIndex:8] boolValue]);
  
  __weak __typeof(self) weakSelf = self;
  void (^onClose)(void) = ^{
    __strong __typeof(weakSelf) strongSelf = weakSelf;
    if (!strongSelf) return;
    
    dispatch_async(dispatch_get_main_queue(), ^{
      [strongSelf.commandDelegate evalJs:
       @"cordova.fireDocumentEvent('barkoderCloseButtonTappedEvent')"];
    });
  };
  
  NSString *base64CustomIcon = [command.arguments objectAtIndex:9];
  
  [self.commandDelegate runInBackground:^{
    __typeof(self) strongSelf = weakSelf;
    if (!strongSelf) return;
    
    UIImage *customIcon = [strongSelf imageFromBase64String:base64CustomIcon];
    
    dispatch_async(dispatch_get_main_queue(), ^{
      [barkoderView configureCloseButtonWithVisible:visible position:position iconSize:iconSize tintColor:tintColor backgroundColor:backgroundColor cornerRadius:cornerRadius padding:padding useCustomIcon:useCustomIconNum customIcon:customIcon onClose:onClose];
      
      [strongSelf callbackSuccess:command];
    });
  }];
}

- (void)configureFlashButton:(CDVInvokedUrlCommand*)command {
  BOOL visible = [[command.arguments objectAtIndex:0] boolValue];
  CGFloat positionX = (CGFloat)[[command.arguments objectAtIndex:1] doubleValue];
  CGFloat positionY = (CGFloat)[[command.arguments objectAtIndex:2] doubleValue];
  NSValue *position = [NSValue valueWithCGPoint:CGPointMake(positionX, positionY)];
  NSNumber *iconSize = [command.arguments objectAtIndex:3];
  NSString *tintHexString = [command.arguments objectAtIndex:4];
  UIColor *tintColor = [self colorFromHexOrNil:tintHexString];
  NSString *backgroundHexString = [command.arguments objectAtIndex:5];
  UIColor *backgroundColor = [self colorFromHexOrNil:backgroundHexString];
  NSNumber *cornerRadius = [command.arguments objectAtIndex:6];
  NSNumber *padding = [command.arguments objectAtIndex:7];
  NSNumber *useCustomIconNum = ([command.arguments objectAtIndex:8] == (id)[NSNull null])
  ? nil
  : @([[command.arguments objectAtIndex:8] boolValue]);
  
  __weak __typeof(self) weakSelf = self;
  
  NSString *base64CustomIconFlashOn = [command.arguments objectAtIndex:9];
  NSString *base64CustomIconFlashOff = [command.arguments objectAtIndex:10];
  
  [self.commandDelegate runInBackground:^{
    __typeof(self) strongSelf = weakSelf;
    if (!strongSelf) return;
    
    UIImage *customIconFlashOn = [self imageFromBase64String:base64CustomIconFlashOn];
    UIImage *customIconFlashOff = [self imageFromBase64String:base64CustomIconFlashOff];
    
    dispatch_async(dispatch_get_main_queue(), ^{
      [barkoderView configureFlashButtonWithVisible:visible position:position iconSize:iconSize tintColor:tintColor backgroundColor:backgroundColor cornerRadius:cornerRadius padding:padding useCustomIcon:useCustomIconNum customIconFlashOn:customIconFlashOn customIconFlashOff:customIconFlashOff];
      
      [strongSelf callbackSuccess:command];
    });
  }];
}

- (void)configureZoomButton:(CDVInvokedUrlCommand*)command {
  BOOL visible = [[command.arguments objectAtIndex:0] boolValue];
  CGFloat positionX = (CGFloat)[[command.arguments objectAtIndex:1] doubleValue];
  CGFloat positionY = (CGFloat)[[command.arguments objectAtIndex:2] doubleValue];
  NSValue *position = [NSValue valueWithCGPoint:CGPointMake(positionX, positionY)];
  NSNumber *iconSize = [command.arguments objectAtIndex:3];
  NSString *tintHexString = [command.arguments objectAtIndex:4];
  UIColor *tintColor = [self colorFromHexOrNil:tintHexString];
  NSString *backgroundHexString = [command.arguments objectAtIndex:5];
  UIColor *backgroundColor = [self colorFromHexOrNil:backgroundHexString];
  NSNumber *cornerRadius = [command.arguments objectAtIndex:6];
  NSNumber *padding = [command.arguments objectAtIndex:7];
  NSNumber *useCustomIconNum = ([command.arguments objectAtIndex:8] == (id)[NSNull null])
  ? nil
  : @([[command.arguments objectAtIndex:8] boolValue]);
  
  __weak __typeof(self) weakSelf = self;
  
  NSString *base64CustomIconZoomedIn  = [command.arguments objectAtIndex:9];
  NSString *base64CustomIconZoomedOut = [command.arguments objectAtIndex:10];
  NSNumber *zoomedInFactor  = [command.arguments objectAtIndex:11];
  NSNumber *zoomedOutFactor = [command.arguments objectAtIndex:12];
  
  [self.commandDelegate runInBackground:^{
    __typeof(self) strongSelf = weakSelf;
    if (!strongSelf) return;
    
    UIImage *customIconZoomedIn = [self imageFromBase64String:base64CustomIconZoomedIn];
    UIImage *customIconZoomedOut = [self imageFromBase64String:base64CustomIconZoomedOut];
    
    dispatch_async(dispatch_get_main_queue(), ^{
      [barkoderView configureZoomButtonWithVisible:visible position:position iconSize:iconSize tintColor:tintColor backgroundColor:backgroundColor cornerRadius:cornerRadius padding:padding useCustomIcon:useCustomIconNum customIconZoomedIn:customIconZoomedIn customIconZoomedOut:customIconZoomedOut zoomedInFactor:zoomedInFactor zoomedOutFactor:zoomedOutFactor];
      
      [strongSelf callbackSuccess:command];
    });
  }];
}

- (void)selectVisibleBarcodes:(CDVInvokedUrlCommand*)command {
    [barkoderView selectVisibleBarcodes];
    
    [self callbackSuccess:command];
}

- (void)resetARCache:(CDVInvokedUrlCommand*)command {
    [barkoderView resetARCache];
    
    [self callbackSuccess:command];
}

- (void)setPowerSavingMode:(CDVInvokedUrlCommand *)command {
    int powerSavingMode = [[command.arguments objectAtIndex:0] intValue];
    [barkoderView.config setPowerSavingMode:powerSavingMode];
    [self callbackSuccess:command];
}


- (void)setLocationCornerRadius:(CDVInvokedUrlCommand *)command {
    barkoderView.config.locationCornerRadius = [[command.arguments objectAtIndex:0] floatValue];
    [self callbackSuccess:command];
}

- (void)setShowFrameCandidates:(CDVInvokedUrlCommand *)command {
    barkoderView.config.showFrameCandidates = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setAutoBoostEnabled:(CDVInvokedUrlCommand *)command {
    barkoderView.config.autoBoostEnabled = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setResultConfirmationResetOnNewBarcodeMs:(CDVInvokedUrlCommand *)command {
    barkoderView.config.resultConfirmationResetOnNewBarcodeMs = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setScanLayout:(CDVInvokedUrlCommand *)command {
    NSString *value = [command.arguments objectAtIndex:0];
    if (![value isKindOfClass:[NSString class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: value"];
        return;
    }
    barkoderView.config.decoderConfig.scanLayout = value;
    [self callbackSuccess:command];
}

- (void)setARUseGyroscope:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.useGyroscope = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setARHideOutsideScanArea:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.hideOutsideScanArea = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setARCornerRadius:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.cornerRadius = [[command.arguments objectAtIndex:0] floatValue];
    [self callbackSuccess:command];
}

- (void)setARScanLayoutAutoAccept:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.scanLayoutAutoAccept = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setARScanLayoutTextInside:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.scanLayoutTextInside = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setARLocationTransitionAcceleration:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.locationTransitionAcceleration = [[command.arguments objectAtIndex:0] floatValue];
    [self callbackSuccess:command];
}

- (void)setARLocationTransitionDeceleration:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.locationTransitionDeceleration = [[command.arguments objectAtIndex:0] floatValue];
    [self callbackSuccess:command];
}

- (void)setARAppearDurationMs:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.appearDurationMs = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setARAppearStartPercent:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.appearStartPercent = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setARAppearCurve:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.appearCurve = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setARRevealMaxSpeedPercent:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.revealMaxSpeedPercent = [[command.arguments objectAtIndex:0] floatValue];
    [self callbackSuccess:command];
}

- (void)setARGlideMaxJump:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.glideMaxJump = [[command.arguments objectAtIndex:0] floatValue];
    [self callbackSuccess:command];
}

- (void)setARSkipTrackedRegions:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.skipTrackedRegions = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setARSkipRefreshMs:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.skipRefreshMs = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setARSkipMaxResults:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.skipMaxResults = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setARSkipMaxSpeedPercent:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.skipMaxSpeedPercent = [[command.arguments objectAtIndex:0] floatValue];
    [self callbackSuccess:command];
}

- (void)setARSkipLookWhileMoving:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.skipLookWhileMoving = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setARShowSkippedShade:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.showSkippedShade = [[command.arguments objectAtIndex:0] boolValue];
    [self callbackSuccess:command];
}

- (void)setARPredictionMaxMs:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.predictionMaxMs = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setARDecodingTimeoutMs:(CDVInvokedUrlCommand *)command {
    barkoderView.config.arConfig.decodingTimeoutMs = [[command.arguments objectAtIndex:0] integerValue];
    [self callbackSuccess:command];
}

- (void)setQrEffort:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.qr.effort = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setQrSmartGrid:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.qr.smartGrid = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setQrDeblur:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.qr.deblur = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setDatamatrixEffort:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.datamatrix.effort = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setDatamatrixSmartGrid:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.datamatrix.smartGrid = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setDatamatrixDeblur:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.datamatrix.deblur = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setPdf417Effort:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.PDF417.effort = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setPdf417Deblur:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.PDF417.deblur = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setAztecSmartGrid:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.aztec.smartGrid = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setAztecDeblur:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.aztec.deblur = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setCode128Deblur:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.code128Deblur = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)setDecodingTimeoutMs:(CDVInvokedUrlCommand *)command {
    barkoderView.config.decoderConfig.decodingTimeoutMs = [[command.arguments objectAtIndex:0] intValue];
    [self callbackSuccess:command];
}

- (void)checkScanLayout:(CDVInvokedUrlCommand *)command {
    NSString *layout = [command.arguments objectAtIndex:0];
    if (![layout isKindOfClass:[NSString class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: layout"];
        return;
    }
    [self callbackSuccessMessage:command message:[Config checkScanLayout:layout]];
}

- (void)resetScanLayout:(CDVInvokedUrlCommand *)command {
    [barkoderView resetScanLayout];
    [self callbackSuccess:command];
}

- (void)acceptScanLayout:(CDVInvokedUrlCommand *)command {
    [barkoderView acceptScanLayout];
    [self callbackSuccess:command];
}

- (void)configureScanLayoutButtons:(CDVInvokedUrlCommand *)command {
    NSDictionary *options = [[command.arguments objectAtIndex:0] isKindOfClass:[NSDictionary class]] ? [command.arguments objectAtIndex:0] : @{};
    
    NSValue *frame = nil;
    NSDictionary *frameDictionary = [options[@"frame"] isKindOfClass:[NSDictionary class]] ? options[@"frame"] : nil;
    if (frameDictionary) {
        if (![frameDictionary[@"x"] isKindOfClass:[NSNumber class]] || ![frameDictionary[@"y"] isKindOfClass:[NSNumber class]] ||
            ![frameDictionary[@"width"] isKindOfClass:[NSNumber class]] || ![frameDictionary[@"height"] isKindOfClass:[NSNumber class]]) {
            [self callbackErrorMessage:command message:@"Missing or invalid argument: frame"];
            return;
        }
        frame = [NSValue valueWithCGRect:CGRectMake([frameDictionary[@"x"] doubleValue], [frameDictionary[@"y"] doubleValue],
                                                    [frameDictionary[@"width"] doubleValue], [frameDictionary[@"height"] doubleValue])];
    }
    
    // An option left out keeps the SDK's default
    BOOL visible = [options[@"visible"] isKindOfClass:[NSNumber class]] ? [options[@"visible"] boolValue] : YES;
    NSString *resetTitle = [options[@"resetTitle"] isKindOfClass:[NSString class]] ? options[@"resetTitle"] : nil;
    NSString *acceptTitle = [options[@"acceptTitle"] isKindOfClass:[NSString class]] ? options[@"acceptTitle"] : nil;
    UIImage *resetIcon = [options[@"resetIcon"] isKindOfClass:[NSString class]] ? [self imageFromBase64String:options[@"resetIcon"]] : nil;
    UIImage *acceptIcon = [options[@"acceptIcon"] isKindOfClass:[NSString class]] ? [self imageFromBase64String:options[@"acceptIcon"]] : nil;
    NSNumber *cornerRadius = [options[@"cornerRadius"] isKindOfClass:[NSNumber class]] ? options[@"cornerRadius"] : nil;
    
    __weak __typeof(self) weakSelf = self;
    [barkoderView configureScanLayoutButtonsWithVisible:visible
                                                  frame:frame
                                             resetTitle:resetTitle
                                            acceptTitle:acceptTitle
                                              resetIcon:resetIcon
                                             acceptIcon:acceptIcon
                                             titleColor:[self colorFromHexOrNil:options[@"titleColor"]]
                                             resetColor:[self colorFromHexOrNil:options[@"resetColor"]]
                                     acceptColorWaiting:[self colorFromHexOrNil:options[@"acceptColorWaiting"]]
                                    acceptColorRequired:[self colorFromHexOrNil:options[@"acceptColorRequired"]]
                                    acceptColorComplete:[self colorFromHexOrNil:options[@"acceptColorComplete"]]
                                           cornerRadius:cornerRadius
                                         onStateChanged:^(BarkoderScanLayoutState * _Nonnull state) {
        __strong __typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf) return;
        NSString *stateJson = [strongSelf scanLayoutStateToJson:state];
        [strongSelf.commandDelegate evalJs:[NSString stringWithFormat:@"cordova.fireDocumentEvent('barkoderScanLayoutStateChangedEvent', %@)", stateJson]];
    }];
    
    [self callbackSuccess:command];
}

- (void)setRoiExposureMetering:(CDVInvokedUrlCommand *)command {
    NSInteger sizePercent = [[command.arguments objectAtIndex:0] integerValue];
    [barkoderView setROIExposureMeteringWithSizePercent:sizePercent];
    [self callbackSuccess:command];
}

- (void)setOcrTextLanguages:(CDVInvokedUrlCommand *)command {
    NSArray *languages = [command.arguments objectAtIndex:0];
    if (![languages isKindOfClass:[NSArray class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: languages"];
        return;
    }
    for (id language in languages) {
        if (![language isKindOfClass:[NSString class]]) {
            [self callbackErrorMessage:command message:@"Missing or invalid argument: languages"];
            return;
        }
    }
    barkoderView.config.decoderConfig.ocrText.languages = languages;
    [self callbackSuccess:command];
}

- (void)addMLModelFile:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    NSString *path = [command.arguments objectAtIndex:1];
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type] || ![path isKindOfClass:[NSString class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type, path"];
        return;
    }
    NSString *error = nil;
    int result = [Config addMLModelFile:type path:path name:[self stringOrNil:[command.arguments objectAtIndex:2]] error:&error];
    [self callbackSuccessDictionary:command dictionary:[self mlModelResult:result error:error]];
}

- (void)addMLModelData:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    NSString *base64 = [command.arguments objectAtIndex:1];
    NSData *data = [base64 isKindOfClass:[NSString class]] ? [[NSData alloc] initWithBase64EncodedString:base64 options:NSDataBase64DecodingIgnoreUnknownCharacters] : nil;
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type] || !data) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type, base64"];
        return;
    }
    NSString *error = nil;
    int result = [Config addMLModelData:type data:data name:[self stringOrNil:[command.arguments objectAtIndex:2]] error:&error];
    [self callbackSuccessDictionary:command dictionary:[self mlModelResult:result error:error]];
}

- (void)addMLModelFolder:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    NSString *path = [command.arguments objectAtIndex:1];
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type] || ![path isKindOfClass:[NSString class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type, path"];
        return;
    }
    NSString *error = nil;
    int result = [Config addMLModelFolder:type path:path error:&error];
    [self callbackSuccessDictionary:command dictionary:[self mlModelResult:result error:error]];
}

- (void)setMLModel:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type"];
        return;
    }
    NSString *error = nil;
    int result = [Config setMLModel:type index:[[command.arguments objectAtIndex:1] intValue] error:&error];
    [self callbackSuccessDictionary:command dictionary:[self mlModelResult:result error:error]];
}

- (void)setMLModelByName:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    NSString *name = [command.arguments objectAtIndex:1];
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type] || ![name isKindOfClass:[NSString class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type, name"];
        return;
    }
    NSString *error = nil;
    int result = [Config setMLModelByName:type name:name error:&error];
    [self callbackSuccessDictionary:command dictionary:[self mlModelResult:result error:error]];
}

// MARK: - Getters

- (void)isFlashAvailable:(CDVInvokedUrlCommand *)command {
    [barkoderView isFlashAvailable:^(BOOL flashAvailable) {
        [self callbackSuccessBoolean:command boolean:flashAvailable];
    }];
}

- (void)isPreviewMirrored:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.previewMirrored];
}

- (void)isCloseSessionOnResultEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config closeSessionOnResultEnabled]];
}

- (void)isImageResultEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config imageResultEnabled]];
}

- (void)isLocationInImageResultEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config locationInImageResultEnabled]];
}

- (void)isLocationInPreviewEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config locationInPreviewEnabled]];
}

- (void)isPinchToZoomEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config pinchToZoomEnabled]];
}

- (void)isRegionOfInterestVisible:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config regionOfInterestVisible]];
}

- (void)isBeepOnSuccessEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config beepOnSuccessEnabled]];
}

- (void)isVibrateOnSuccessEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config vibrateOnSuccessEnabled]];
}

- (void)getVersion:(CDVInvokedUrlCommand*)command {
    [self callbackSuccessMessage:command message:[iBarkoder GetVersion]];
}

- (void)getLibVersion:(CDVInvokedUrlCommand*)command {
    [self callbackSuccessMessage:command message:[iBarkoder GetLibVersion]];
}

- (void)getLocationLineColorHex:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config locationLineColor]]];
}

- (void)getRoiLineColorHex:(CDVInvokedUrlCommand*)command {
    [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config roiLineColor]]];
}

- (void)getRoiOverlayBackgroundColorHex:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config roiOverlayBackgroundColor]]];
}

- (void)getMaxZoomFactor:(CDVInvokedUrlCommand *)command {
    [barkoderView getMaxZoomFactor:^(float maxZoomFactor) {
        [self callbackSuccessDouble:command value:maxZoomFactor];
    }];
}

- (void)getLocationLineWidth:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config locationLineWidth]];
}

- (void)getCurrentZoomFactor:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView getCurrentZoomFactor]];
}

- (void)getRoiLineWidth:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config roiLineWidth]];
}

- (void)getRegionOfInterest:(CDVInvokedUrlCommand *)command {
    CGRect roi = [barkoderView.config getRegionOfInterest];
    
    if (CGRectIsNull(roi)) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARKODER_CONFIG_IS_NOT_VALID]];
        return;
    }
    
    NSString *roiString = [NSString stringWithFormat:@"%.02f, %.02f, %.02f, %.02f", roi.origin.x, roi.origin.y, roi.size.width, roi.size.height];
    
    
    [self callbackSuccessMessage:command message:roiString];
}

- (void)getBarcodeTypeLengthRange:(CDVInvokedUrlCommand *)command {
    int typeRawValue = [[command.arguments objectAtIndex:0 ] intValue];
    
    Config *decoderConfig = barkoderView.config.decoderConfig;
    DecoderType decoderType = (DecoderType) typeRawValue;
    SpecificConfig *specificConfig = [[SpecificConfig alloc] initWithDecoderType:decoderType];
    
    if (!specificConfig) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_FOUNDED]];
        return;
    }
    
    switch ([specificConfig decoderType]) {
        case Code128:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.code128.minimumLength, decoderConfig.code128.maximumLength]];
            break;
        case Code93:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.code93.minimumLength, decoderConfig.code93.maximumLength]];
            break;
        case Code39:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.code39.minimumLength, decoderConfig.code39.maximumLength]];
            break;
        case Code11:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.code11.minimumLength, decoderConfig.code11.maximumLength]];
            break;
        case Msi:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.msi.minimumLength, decoderConfig.msi.maximumLength]];
            break;
        case Codabar:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.codabar.minimumLength, decoderConfig.codabar.maximumLength]];
            break;
        case Pharmacode:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.pharmacode.minimumLength, decoderConfig.pharmacode.maximumLength]];
            break;
        case PharmacodeTwoTrack:
            [self callbackSuccessMessage:command message:[NSString stringWithFormat:@"%d, %d", decoderConfig.pharmacodeTwoTrack.minimumLength, decoderConfig.pharmacodeTwoTrack.maximumLength]];
            break;
        default:
            [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_SUPPORTED]];
    }
}

- (void)getMsiChecksumType:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.msi.checksum];
}

- (void)getCode39ChecksumType:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.code39.checksum];
}

- (void)getCode11ChecksumType:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.code11.checksum];
}

- (void)getEncodingCharacterSet:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:barkoderView.config.decoderConfig.encodingCharacterSet];
}

- (void)getDecodingSpeed:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.decodingSpeed];
}

- (void)getFormattingType:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.formatting];
}

- (void)getThreadsLimit:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config getThreadsLimit]];
}

- (void)getMaximumResultsCount:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:barkoderView.config.decoderConfig.maximumResultsCount];
}

- (void)isBarcodeTypeEnabled:(CDVInvokedUrlCommand *)command {
    int typeRawValue = [[command.arguments objectAtIndex:0 ] intValue];
    
    Config *decoderConfig = barkoderView.config.decoderConfig;
    DecoderType decoderType = (DecoderType) typeRawValue;
    SpecificConfig *specificConfig = [[SpecificConfig alloc] initWithDecoderType:decoderType];
    
    if (!specificConfig) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_FOUNDED]];
        return;
    }
    
    switch ([specificConfig decoderType]) {
        case Aztec:
            [self callbackSuccessBoolean:command boolean:decoderConfig.aztec.enabled];
            break;
        case AztecCompact:
            [self callbackSuccessBoolean:command boolean:decoderConfig.aztecCompact.enabled];
            break;
        case QR:
            [self callbackSuccessBoolean:command boolean:decoderConfig.qr.enabled];
            break;
        case QRMicro:
            [self callbackSuccessBoolean:command boolean:decoderConfig.qrMicro.enabled];
            break;
        case Code128:
            [self callbackSuccessBoolean:command boolean:decoderConfig.code128.enabled];
            break;
        case Code93:
            [self callbackSuccessBoolean:command boolean:decoderConfig.code93.enabled];
            break;
        case Code39:
            [self callbackSuccessBoolean:command boolean:decoderConfig.code39.enabled];
            break;
        case Codabar:
            [self callbackSuccessBoolean:command boolean:decoderConfig.codabar.enabled];
            break;
        case Code11:
            [self callbackSuccessBoolean:command boolean:decoderConfig.code11.enabled];
            break;
        case Msi:
            [self callbackSuccessBoolean:command boolean:decoderConfig.msi.enabled];
            break;
        case UpcA:
            [self callbackSuccessBoolean:command boolean:decoderConfig.upcA.enabled];
            break;
        case UpcE:
            [self callbackSuccessBoolean:command boolean:decoderConfig.upcE.enabled];
            break;
        case UpcE1:
            [self callbackSuccessBoolean:command boolean:decoderConfig.upcE1.enabled];
            break;
        case Ean13:
            [self callbackSuccessBoolean:command boolean:decoderConfig.ean13.enabled];
            break;
        case Ean8:
            [self callbackSuccessBoolean:command boolean:decoderConfig.ean8.enabled];
            break;
        case PDF417:
            [self callbackSuccessBoolean:command boolean:decoderConfig.PDF417.enabled];
            break;
        case PDF417Micro:
            [self callbackSuccessBoolean:command boolean:decoderConfig.PDF417Micro.enabled];
            break;
        case Datamatrix:
            [self callbackSuccessBoolean:command boolean:decoderConfig.datamatrix.enabled];
            break;
        case Code25:
            [self callbackSuccessBoolean:command boolean:decoderConfig.code25.enabled];
            break;
        case Interleaved25:
            [self callbackSuccessBoolean:command boolean:decoderConfig.interleaved25.enabled];
            break;
        case ITF14:
            [self callbackSuccessBoolean:command boolean:decoderConfig.itf14.enabled];
            break;
        case IATA25:
            [self callbackSuccessBoolean:command boolean:decoderConfig.iata25.enabled];
            break;
        case Matrix25:
            [self callbackSuccessBoolean:command boolean:decoderConfig.matrix25.enabled];
            break;
        case Datalogic25:
            [self callbackSuccessBoolean:command boolean:decoderConfig.datalogic25.enabled];
            break;
        case COOP25:
            [self callbackSuccessBoolean:command boolean:decoderConfig.coop25.enabled];
            break;
        case Code32:
            [self callbackSuccessBoolean:command boolean:decoderConfig.code32.enabled];
            break;
        case Telepen:
            [self callbackSuccessBoolean:command boolean:decoderConfig.telepen.enabled];
            break;
        case Dotcode:
            [self callbackSuccessBoolean:command boolean:decoderConfig.dotcode.enabled];
            break;
        case IDDocument:
            [self callbackSuccessBoolean:command boolean:decoderConfig.idDocument.enabled];
            break;
        case Databar14:
            [self callbackSuccessBoolean:command boolean:decoderConfig.databar14.enabled];
          break;
        case DatabarLimited:
            [self callbackSuccessBoolean:command boolean:decoderConfig.databarLimited.enabled];
          break;
        case DatabarExpanded:
            [self callbackSuccessBoolean:command boolean:decoderConfig.databarExpanded.enabled];
          break;
        case PostalIMB:
            [self callbackSuccessBoolean:command boolean:decoderConfig.postalIMB.enabled];
            break;
        case Postnet:
            [self callbackSuccessBoolean:command boolean:decoderConfig.postnet.enabled];
            break;
        case Planet:
            [self callbackSuccessBoolean:command boolean:decoderConfig.planet.enabled];
            break;
        case AustralianPost:
            [self callbackSuccessBoolean:command boolean:decoderConfig.australianPost.enabled];
            break;
        case RoyalMail:
            [self callbackSuccessBoolean:command boolean:decoderConfig.royalMail.enabled];
            break;
        case KIX:
            [self callbackSuccessBoolean:command boolean:decoderConfig.kix.enabled];
            break;
        case JapanesePost:
            [self callbackSuccessBoolean:command boolean:decoderConfig.japanesePost.enabled];
            break;
        case MaxiCode:
            [self callbackSuccessBoolean:command boolean:decoderConfig.maxiCode.enabled];
            break;
        case OCRText:
            [self callbackSuccessBoolean:command boolean:decoderConfig.ocrText.enabled];
            break;
        case RMQR:
            [self callbackSuccessBoolean:command boolean:decoderConfig.rmqr.enabled];
            break;
        case Pharmacode:
            [self callbackSuccessBoolean:command boolean:decoderConfig.pharmacode.enabled];
            break;
        case PharmacodeTwoTrack:
            [self callbackSuccessBoolean:command boolean:decoderConfig.pharmacodeTwoTrack.enabled];
            break;
        case UPU4State:
            [self callbackSuccessBoolean:command boolean:decoderConfig.upu4State.enabled];
            break;
        case CanadaPost:
            [self callbackSuccessBoolean:command boolean:decoderConfig.canadaPost.enabled];
            break;
        case HanXin:
            [self callbackSuccessBoolean:command boolean:decoderConfig.hanXin.enabled];
            break;
        case Mailmark:
            [self callbackSuccessBoolean:command boolean:decoderConfig.mailmark.enabled];
            break;
        case CEPNet:
            [self callbackSuccessBoolean:command boolean:decoderConfig.cepnet.enabled];
            break;
        default:
            [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_FOUNDED]];
    }
}

- (void)getMulticodeCachingEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config getMulticodeCachingEnabled]];
}

- (void)getMulticodeCachingDuration:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config getMulticodeCachingDuration]];
}

- (void)isUpcEanDeblurEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.decoderConfig upcEanDeblur]];
}

- (void)isMisshaped1DEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.decoderConfig enableMisshaped1D]];
}

- (void)isBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config barcodeThumbnailOnResult]];
}

- (void)getThresholdBetweenDuplicatesScans:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config thresholdBetweenDuplicatesScans]];
}

- (void)getResultConfirmationCount:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config resultConfirmationCount]];
}

- (void)getResultConfirmationTimeoutMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config resultConfirmationTimeoutMs]];
}

- (void)getResultConfirmationMinDurationMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config resultConfirmationMinDurationMs]];
}

- (void)isVINRestrictionsEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.decoderConfig enableVINRestrictions]];
}

- (void)getBarkoderResolution:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config barkoderResolution]];
}

- (void)getRoiCenterMark:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config roiCenterMark]];
}

- (void)isDatamatrixDpmModeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL isEnabled = (barkoderView.config.decoderConfig.datamatrix.dpmMode != 0);
    [self callbackSuccessBoolean:command boolean:isEnabled];
}

- (void)isQrDpmModeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL isEnabled = (barkoderView.config.decoderConfig.qr.dpmMode != 0);
    [self callbackSuccessBoolean:command boolean:isEnabled];
}

- (void)isQrMicroDpmModeEnabled:(CDVInvokedUrlCommand *)command {
    BOOL isEnabled = (barkoderView.config.decoderConfig.qrMicro.dpmMode != 0);
    [self callbackSuccessBoolean:command boolean:isEnabled];
}

- (void)isQrMultiPartMergeEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.decoderConfig.qr multiPartMerge]];
}

- (void)isIdDocumentMasterChecksumEnabled:(CDVInvokedUrlCommand *)command {
    BOOL isEnabled = (barkoderView.config.decoderConfig.idDocument.masterChecksum == 1);
    [self callbackSuccessBoolean:command boolean:isEnabled];
}

- (void)getScanningIndicatorColorHex:(CDVInvokedUrlCommand *)command {
  [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config scanningIndicatorColor]]];
}

- (void)getScanningIndicatorWidth:(CDVInvokedUrlCommand *)command {
  [self callbackSuccessDouble:command value:[barkoderView.config scanningIndicatorWidth]];
}

- (void)getScanningIndicatorAnimation:(CDVInvokedUrlCommand *)command {
  [self callbackSuccessInt:command value:(int)[barkoderView.config scanningIndicatorAnimation]];
}

- (void)isScanningIndicatorAlwaysVisible:(CDVInvokedUrlCommand *)command {
  [self callbackSuccessBoolean:command boolean:[barkoderView.config scanningIndicatorAlwaysVisible]];
}

- (void)getShowDuplicatesLocations:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config showDuplicatesLocations]];
}

- (void)getARMode:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config.arConfig arMode]];
}

- (void)getARResultDisappearanceDelayMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config.arConfig resultDisappearanceDelayMs]];
}

- (void)getARLocationTransitionSpeed:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig locationTransitionSpeed]];
}

- (void)getAROverlayRefresh:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config.arConfig overlayRefresh]];
}

- (void)getARSelectedLocationColor:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config.arConfig selectedLocationColor]]];
}

- (void)getARNonSelectedLocationColor:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config.arConfig nonSelectedLocationColor]]];
}

- (void)getARSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig selectedLocationLineWidth]];
}

- (void)getARNonSelectedLocationLineWidth:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig nonSelectedLocationLineWidth]];
}

- (void)getARLocationType:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config.arConfig locationType]];
}

- (void)isARDoubleTapToFreezeEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.arConfig doubleTapToFreezeEnabled]];
}

- (void)isARImageResultEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.arConfig imageResultEnabled]];
}

- (void)isARBarcodeThumbnailOnResultEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.arConfig barcodeThumbnailOnResult]];
}

- (void)getARResultLimit:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config.arConfig resultLimit]];
}

- (void)getARContinueScanningOnLimit:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.arConfig continueScanningOnLimit]];
}

- (void)getAREmitResultsAtSessionEndOnly:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.arConfig emitResultsAtSessionEndOnly]];
}

- (void)getARHeaderHeight:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig headerHeight]];
}

- (void)getARHeaderShowMode:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)[barkoderView.config.arConfig headerShowMode]];
}

- (void)getARHeaderMaxTextHeight:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig headerMaxTextHeight]];
}

- (void)getARHeaderMinTextHeight:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig headerMinTextHeight]];
}

- (void)getARHeaderTextColorSelected:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config.arConfig headerTextColorSelected]]];
}

- (void)getARHeaderTextColorNonSelected:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:[self colorToHex:[barkoderView.config.arConfig headerTextColorNonSelected]]];
}

- (void)getARHeaderHorizontalTextMargin:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig headerHorizontalTextMargin]];
}

- (void)getARHeaderVerticalTextMargin:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:[barkoderView.config.arConfig headerVerticalTextMargin]];
}

- (void)getARHeaderTextFormat:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:[barkoderView.config.arConfig headerTextFormat]];
}

- (void)getARReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.arConfig returnOnlyMatchedResults]];
}

- (void)getARDisplayOnlyMatchedResults:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:[barkoderView.config.arConfig displayOnlyMatchedResults]];
}

- (void)getPowerSavingMode:(CDVInvokedUrlCommand *)command {
  [self callbackSuccessInt:command value:(int)[barkoderView.config powerSavingMode]];
}

- (void)getDeviceId:(CDVInvokedUrlCommand *)command {
  [self callbackSuccessMessage:command message:[barkoderView.config.decoderConfig getDeviceId]];
}

- (void)setMatchFilter:(CDVInvokedUrlCommand *)command {
    NSString *value = [command.arguments objectAtIndex:0];
    barkoderView.config.decoderConfig.matchFilter = value;
    [self callbackSuccess:command];
}

- (void)getMatchFilter:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:barkoderView.config.decoderConfig.matchFilter];
}

- (void)setReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command {
    BOOL value = [[command.arguments objectAtIndex:0] boolValue];
    barkoderView.config.decoderConfig.returnOnlyMatchedResults = value;
    [self callbackSuccess:command];
}

- (void)getReturnOnlyMatchedResults:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.decoderConfig.returnOnlyMatchedResults];
}

- (void)getLocationCornerRadius:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:barkoderView.config.locationCornerRadius];
}

- (void)getShowFrameCandidates:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.showFrameCandidates];
}

- (void)isAutoBoostEnabled:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.autoBoostEnabled];
}

- (void)getResultConfirmationResetOnNewBarcodeMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.resultConfirmationResetOnNewBarcodeMs];
}

- (void)getScanLayout:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessMessage:command message:barkoderView.config.decoderConfig.scanLayout];
}

- (void)getARUseGyroscope:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.arConfig.useGyroscope];
}

- (void)getARHideOutsideScanArea:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.arConfig.hideOutsideScanArea];
}

- (void)getARCornerRadius:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:barkoderView.config.arConfig.cornerRadius];
}

- (void)getARScanLayoutAutoAccept:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.arConfig.scanLayoutAutoAccept];
}

- (void)getARScanLayoutTextInside:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.arConfig.scanLayoutTextInside];
}

- (void)getARLocationTransitionAcceleration:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:barkoderView.config.arConfig.locationTransitionAcceleration];
}

- (void)getARLocationTransitionDeceleration:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:barkoderView.config.arConfig.locationTransitionDeceleration];
}

- (void)getARAppearDurationMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.arConfig.appearDurationMs];
}

- (void)getARAppearStartPercent:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.arConfig.appearStartPercent];
}

- (void)getARAppearCurve:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.arConfig.appearCurve];
}

- (void)getARRevealMaxSpeedPercent:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:barkoderView.config.arConfig.revealMaxSpeedPercent];
}

- (void)getARGlideMaxJump:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:barkoderView.config.arConfig.glideMaxJump];
}

- (void)getARSkipTrackedRegions:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.arConfig.skipTrackedRegions];
}

- (void)getARSkipRefreshMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.arConfig.skipRefreshMs];
}

- (void)getARSkipMaxResults:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.arConfig.skipMaxResults];
}

- (void)getARSkipMaxSpeedPercent:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessDouble:command value:barkoderView.config.arConfig.skipMaxSpeedPercent];
}

- (void)getARSkipLookWhileMoving:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.arConfig.skipLookWhileMoving];
}

- (void)getARShowSkippedShade:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessBoolean:command boolean:barkoderView.config.arConfig.showSkippedShade];
}

- (void)getARPredictionMaxMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.arConfig.predictionMaxMs];
}

- (void)getARDecodingTimeoutMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.arConfig.decodingTimeoutMs];
}

- (void)getQrEffort:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.qr.effort];
}

- (void)getQrSmartGrid:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.qr.smartGrid];
}

- (void)getQrDeblur:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.qr.deblur];
}

- (void)getDatamatrixEffort:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.datamatrix.effort];
}

- (void)getDatamatrixSmartGrid:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.datamatrix.smartGrid];
}

- (void)getDatamatrixDeblur:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.datamatrix.deblur];
}

- (void)getPdf417Effort:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.PDF417.effort];
}

- (void)getPdf417Deblur:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.PDF417.deblur];
}

- (void)getAztecSmartGrid:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.aztec.smartGrid];
}

- (void)getAztecDeblur:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.aztec.deblur];
}

- (void)getCode128Deblur:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.code128Deblur];
}

- (void)getDecodingTimeoutMs:(CDVInvokedUrlCommand *)command {
    [self callbackSuccessInt:command value:(int)barkoderView.config.decoderConfig.decodingTimeoutMs];
}

- (void)getOcrTextLanguages:(CDVInvokedUrlCommand *)command {
    NSArray *languages = barkoderView.config.decoderConfig.ocrText.languages ?: @[];
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsArray:languages];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

- (void)getAvailableTextLanguages:(CDVInvokedUrlCommand *)command {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsArray:[Config getAvailableTextLanguages]];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

- (void)getMLModelCount:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type"];
        return;
    }
    [self callbackSuccessInt:command value:[Config getMLModelCount:type]];
}

- (void)getMLModelInfo:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type"];
        return;
    }
    // nil for a wrong index
    NSDictionary *info = [Config getMLModelInfo:type index:[[command.arguments objectAtIndex:1] intValue]];
    if (info) {
        [self callbackSuccessDictionary:command dictionary:info];
    } else {
        [self callbackSuccess:command];
    }
}

- (void)getMLModel:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type"];
        return;
    }
    [self callbackSuccessInt:command value:[Config getMLModel:type]];
}

- (void)setBarcodeTypeDecodingMethod:(CDVInvokedUrlCommand *)command {
    id type = [command.arguments objectAtIndex:0];
    id method = [command.arguments objectAtIndex:1];
    if (![type isKindOfClass:[NSNumber class]] || ![self isDecodingMethod:method]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type, method"];
        return;
    }
    SpecificConfig *specificConfig = [self specificConfigFor:[type intValue]];
    if (!specificConfig) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_FOUNDED]];
        return;
    }
    specificConfig.decodingMethod = (DecodingMethod)[method intValue];
    [self callbackSuccess:command];
}

- (void)getBarcodeTypeDecodingMethod:(CDVInvokedUrlCommand *)command {
    id type = [command.arguments objectAtIndex:0];
    if (![type isKindOfClass:[NSNumber class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type"];
        return;
    }
    SpecificConfig *specificConfig = [self specificConfigFor:[type intValue]];
    if (!specificConfig) {
        [self callbackErrorMessage:command message:[self barkoderErorrMessage:BARCODE_TYPE_NOT_FOUNDED]];
        return;
    }
    [self callbackSuccessInt:command value:(int)specificConfig.decodingMethod];
}

- (void)setCustomOptionString:(CDVInvokedUrlCommand *)command {
    NSString *option = [self stringOrNil:[command.arguments objectAtIndex:0]];
    NSString *value = [self stringOrNil:[command.arguments objectAtIndex:1]];
    if (!option || !value) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: option, value"];
        return;
    }
    Config *decoderConfig = barkoderView.config.decoderConfig;
    [self callbackSuccessInt:command value:decoderConfig ? [decoderConfig setcustomOptionString:option value:value] : -1];
}

- (void)getCustomOptionString:(CDVInvokedUrlCommand *)command {
    NSString *option = [self stringOrNil:[command.arguments objectAtIndex:0]];
    if (!option) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: option"];
        return;
    }
    NSString *value = [barkoderView.config.decoderConfig getcustomOptionString:option];
    [self callbackSuccessMessage:command message:value ?: @""];
}

- (void)setGlobalOption:(CDVInvokedUrlCommand *)command {
    id option = [command.arguments objectAtIndex:0];
    id value = [command.arguments objectAtIndex:1];
    if (![self isGlobalOption:option] || ![value isKindOfClass:[NSNumber class]]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: option, value"];
        return;
    }
    [self callbackSuccessInt:command value:[Config setGlobalOption:(GlobalOption)[option intValue] value:[value intValue]]];
}

- (void)getGlobalOption:(CDVInvokedUrlCommand *)command {
    id option = [command.arguments objectAtIndex:0];
    if (![self isGlobalOption:option]) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: option"];
        return;
    }
    [self callbackSuccessInt:command value:[Config getGlobalOption:(GlobalOption)[option intValue]]];
}

- (void)addMLModelAsset:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    NSString *path = [self stringOrNil:[command.arguments objectAtIndex:1]];
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type] || !path) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type, path"];
        return;
    }
    NSString *error = nil;
    int result = [Config addMLModelFile:type path:[self wwwAssetPath:path] name:[self stringOrNil:[command.arguments objectAtIndex:2]] error:&error];
    [self callbackSuccessDictionary:command dictionary:[self mlModelResult:result error:error]];
}

- (void)addMLModelAssets:(CDVInvokedUrlCommand *)command {
    BKModelType type;
    NSString *path = [self stringOrNil:[command.arguments objectAtIndex:1]];
    if (![self mlModelType:[command.arguments objectAtIndex:0] type:&type] || !path) {
        [self callbackErrorMessage:command message:@"Missing or invalid argument: type, path"];
        return;
    }
    NSString *error = nil;
    int result = [Config addMLModelFolder:type path:[self wwwAssetPath:path] error:&error];
    [self callbackSuccessDictionary:command dictionary:[self mlModelResult:result error:error]];
}

- (void)callbackSuccessDictionary:(CDVInvokedUrlCommand*)command dictionary:(NSDictionary*)dictionary {
    pluginResult = [CDVPluginResult resultWithStatus:CDVCommandStatus_OK messageAsDictionary:dictionary];
    [self.commandDelegate sendPluginResult:pluginResult callbackId:command.callbackId];
}

// The ML model type by its number (BarkoderMLModelType); NO for an unknown number
- (BOOL)mlModelType:(id)value type:(BKModelType *)type {
    if (![value isKindOfClass:[NSNumber class]]) return NO;
    switch ([value integerValue]) {
        case BKModelTypeLocator:
            *type = BKModelTypeLocator;
            return YES;
        case BKModelTypeMrzOcr:
            *type = BKModelTypeMrzOcr;
            return YES;
        default:
            return NO;
    }
}

// The result of an ML model call: the SDK's number and its error text
- (NSDictionary *)mlModelResult:(int)result error:(NSString *)error {
    return @{ @"result": @(result), @"error": error ?: @"" };
}

- (NSString *)stringOrNil:(id)value {
    return [value isKindOfClass:[NSString class]] ? value : nil;
}

// The decoder config of a barcode type (BarcodeType number) inside the scanner's config; nil for an unknown number
- (SpecificConfig *)specificConfigFor:(int)typeRawValue {
    Config *decoderConfig = barkoderView.config.decoderConfig;
    if (!decoderConfig || typeRawValue < 0) return nil;
    switch ((DecoderType)typeRawValue) {
        case Aztec: return decoderConfig.aztec;
        case AztecCompact: return decoderConfig.aztecCompact;
        case QR: return decoderConfig.qr;
        case QRMicro: return decoderConfig.qrMicro;
        case Code128: return decoderConfig.code128;
        case Code93: return decoderConfig.code93;
        case Code39: return decoderConfig.code39;
        case Codabar: return decoderConfig.codabar;
        case Code11: return decoderConfig.code11;
        case Msi: return decoderConfig.msi;
        case UpcA: return decoderConfig.upcA;
        case UpcE: return decoderConfig.upcE;
        case UpcE1: return decoderConfig.upcE1;
        case Ean13: return decoderConfig.ean13;
        case Ean8: return decoderConfig.ean8;
        case PDF417: return decoderConfig.PDF417;
        case PDF417Micro: return decoderConfig.PDF417Micro;
        case Datamatrix: return decoderConfig.datamatrix;
        case Code25: return decoderConfig.code25;
        case Interleaved25: return decoderConfig.interleaved25;
        case ITF14: return decoderConfig.itf14;
        case IATA25: return decoderConfig.iata25;
        case Matrix25: return decoderConfig.matrix25;
        case Datalogic25: return decoderConfig.datalogic25;
        case COOP25: return decoderConfig.coop25;
        case Code32: return decoderConfig.code32;
        case Telepen: return decoderConfig.telepen;
        case Dotcode: return decoderConfig.dotcode;
        case IDDocument: return decoderConfig.idDocument;
        case Databar14: return decoderConfig.databar14;
        case DatabarLimited: return decoderConfig.databarLimited;
        case DatabarExpanded: return decoderConfig.databarExpanded;
        case PostalIMB: return decoderConfig.postalIMB;
        case Postnet: return decoderConfig.postnet;
        case Planet: return decoderConfig.planet;
        case AustralianPost: return decoderConfig.australianPost;
        case RoyalMail: return decoderConfig.royalMail;
        case KIX: return decoderConfig.kix;
        case JapanesePost: return decoderConfig.japanesePost;
        case MaxiCode: return decoderConfig.maxiCode;
        case OCRText: return decoderConfig.ocrText;
        case RMQR: return decoderConfig.rmqr;
        case Pharmacode: return decoderConfig.pharmacode;
        case PharmacodeTwoTrack: return decoderConfig.pharmacodeTwoTrack;
        case UPU4State: return decoderConfig.upu4State;
        case CanadaPost: return decoderConfig.canadaPost;
        case HanXin: return decoderConfig.hanXin;
        case Mailmark: return decoderConfig.mailmark;
        case CEPNet: return decoderConfig.cepnet;
        default: return nil;
    }
}

// How a 1D barcode type is read (BarkoderDecodingMethod)
- (BOOL)isDecodingMethod:(id)value {
    return [value isKindOfClass:[NSNumber class]] && [value intValue] >= DecodingMethod_Default && [value intValue] <= DecodingMethod_LineAndSegmented;
}

// A global option of the lib (BarkoderGlobalOption)
- (BOOL)isGlobalOption:(id)value {
    return [value isKindOfClass:[NSNumber class]] && [value intValue] >= GlobalOption_SetMaximumThreads && [value intValue] <= GlobalOption_SetMaximumTotalThreads;
}

// A path in the app's www folder (in the app bundle)
- (NSString *)wwwAssetPath:(NSString *)path {
    NSString *relative = path;
    while ([relative hasPrefix:@"/"]) relative = [relative substringFromIndex:1];
    return [[[NSBundle mainBundle] bundlePath] stringByAppendingPathComponent:[@"www" stringByAppendingPathComponent:relative]];
}

// The state of the scan layout buttons as JSON, for barkoderScanLayoutStateChangedEvent. The label is a decoder result
// like the ones in the scanning results
- (NSString *)scanLayoutStateToJson:(BarkoderScanLayoutState *)state {
    id label = [NSNull null];
    if (state.label) {
        NSDictionary *results = [self barkoderResultsToJson:@[state.label] thumbnails:nil image:nil];
        NSArray *decoderResults = results[@"decoderResults"];
        if (decoderResults.count > 0) label = decoderResults[0];
    }
    NSDictionary *stateJson = @{
        @"acceptState": @(state.acceptState),
        @"canReset": @(state.canReset),
        @"fieldsRead": @(state.fieldsRead),
        @"fieldCount": @(state.fieldCount),
        @"missing": state.missing ?: @[],
        @"label": label
    };
    NSData *data = [NSJSONSerialization dataWithJSONObject:stateJson options:0 error:nil];
    return data ? [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] : @"{}";
}

//MARK: BarkoderUtil

- (NSDictionary *)barkoderResultsToJson:(NSArray<DecoderResult *> * _Nonnull)decoderResults
                             thumbnails:(NSArray<UIImage *> * _Nullable)thumbnails
                                  image:(UIImage * _Nullable)image {
  NSMutableArray *resultsJsonArray = [NSMutableArray array];
  
  // Process each decoder result separately
  for (DecoderResult *decoderResult in decoderResults) {
    NSMutableDictionary *resultJson = [NSMutableDictionary dictionary];
    
    resultJson[@"barcodeType"] = @(decoderResult.barcodeType);
    resultJson[@"barcodeTypeName"] = decoderResult.barcodeTypeName ?: [NSNull null];
    resultJson[@"binaryDataAsBase64"] = [decoderResult.binaryData base64EncodedStringWithOptions:0];
    resultJson[@"textualData"] = decoderResult.textualData ?: [NSNull null];
    resultJson[@"characterSet"] = decoderResult.characterSet ?: [NSNull null];
    resultJson[@"isMatched"] = @(decoderResult.isMatched);
    
    if ([decoderResult.extra isKindOfClass:[NSDictionary class]]) {
      NSDictionary *extraAsDictionary = (NSDictionary *)decoderResult.extra;
      if (extraAsDictionary.count > 0) {
        NSError *error = nil;
        NSData *jsonData = [NSJSONSerialization dataWithJSONObject:extraAsDictionary options:0 error:&error];
        if (jsonData && !error) {
          NSString *jsonString = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
          resultJson[@"extra"] = jsonString;
        }
      }
    }
    
    // Add MRZ images if barcodeTypeName is "MRZ"
    if ([decoderResult.barcodeTypeName isEqualToString:@"MRZ"]) {
      if (decoderResult.images) {
        NSMutableArray *mrzImagesArray = [NSMutableArray array];
        
        for (BKImageDescriptor *imageObject in decoderResult.images) {
          if (imageObject.name && imageObject.image) {
            NSData *imageData = UIImageJPEGRepresentation(imageObject.image, 0.6);
            if (imageData) {
              NSDictionary *imageInfo = @{
                @"name": imageObject.name,
                @"base64": [imageData base64EncodedStringWithOptions:0]
              };
              [mrzImagesArray addObject:imageInfo];
            }
          }
        }
        resultJson[@"mrzImagesAsBase64"] = mrzImagesArray;
      }
    }
    
    if (decoderResult.extra &&
        [decoderResult.extra isKindOfClass:[NSDictionary class]]) {
      NSDictionary *extraDict = (NSDictionary *)decoderResult.extra;
      UIImage *sadlImage = [BarkoderHelper sadlImageFromExtra:extraDict];
      if (sadlImage) {
        NSData *sadlImageData = UIImageJPEGRepresentation(sadlImage, 0.6);
        if (sadlImageData) {
          resultJson[@"sadlImageAsBase64"] = [sadlImageData base64EncodedStringWithOptions:0];
        }
      }
    }
    
    CGPoint *pointsPtr = [decoderResult getLocationPoints];
    if (pointsPtr != NULL) {
        NSMutableArray *pointsJson = [NSMutableArray arrayWithCapacity:4];

        for (int i = 0; i < 4; i++) {
            NSDictionary *pointDict = @{
                @"x": @(pointsPtr[i].x),
                @"y": @(pointsPtr[i].y)
            };
            [pointsJson addObject:pointDict];
        }

        resultJson[@"locationPoints"] = pointsJson;
    }
    
    [resultsJsonArray addObject:resultJson];
  }
  
  // Prepare the final JSON result
  NSMutableDictionary *barkoderResultJson = [NSMutableDictionary dictionary];
  barkoderResultJson[@"decoderResults"] = resultsJsonArray;
  
  // Add thumbnails if present
  if (thumbnails.count > 0) {
    NSMutableArray *thumbnailsBase64Array = [NSMutableArray array];
    for (UIImage *thumbnail in thumbnails) {
      NSData *thumbnailData = UIImageJPEGRepresentation(thumbnail, 0.6);
      if (thumbnailData) {
        [thumbnailsBase64Array addObject:[thumbnailData base64EncodedStringWithOptions:0]];
      }
    }
    barkoderResultJson[@"resultThumbnailsAsBase64"] = thumbnailsBase64Array;
  }
  
  // Add main image if present
  if (image) {
    NSData *imageData = UIImageJPEGRepresentation(image, 0.6);
    if (imageData) {
      barkoderResultJson[@"resultImageAsBase64"] = [imageData base64EncodedStringWithOptions:0];
    }
  }
  
  return barkoderResultJson;
}

- (nullable NSNumber *)parseColor:(NSString *)hexColor {
    NSString *cleanedHexColor = [hexColor stringByReplacingOccurrencesOfString:@"#" withString:@""];
    NSString *argbHexColor = [@"FF" stringByAppendingString:cleanedHexColor];
    return [NSNumber numberWithUnsignedInteger:strtol([argbHexColor UTF8String], NULL, 16)];
}

- (UIColor *)colorWithHexString:(NSString *)hexString command:(CDVInvokedUrlCommand*)command {
    NSString *hex = [[hexString stringByReplacingOccurrencesOfString:@"#" withString:@""] stringByTrimmingCharactersInSet:[NSCharacterSet alphanumericCharacterSet].invertedSet];
    NSScanner *scanner = [NSScanner scannerWithString:hex];
    unsigned long long intVal;
    [scanner scanHexLongLong:&intVal];
    
    unsigned long long a, r, g, b;
    switch (hex.length) {
        case 3: // RGB (12-bit)
            a = 255;
            r = (intVal >> 8) * 17;
            g = (intVal >> 4 & 0xF) * 17;
            b = (intVal & 0xF) * 17;
            break;
        case 6: // RGB (24-bit)
            a = 255;
            r = intVal >> 16;
            g = (intVal >> 8) & 0xFF;
            b = intVal & 0xFF;
            break;
        case 8: // ARGB (32-bit)
            a = intVal >> 24;
            r = (intVal >> 16) & 0xFF;
            g = (intVal >> 8) & 0xFF;
            b = intVal & 0xFF;
            break;
        default:
            [self callbackErrorMessage:command message:[self barkoderErorrMessage:COLOR_NOT_SET]];
            // Adding default colors
            a = 255;
            r = 0;
            g = 0;
            b = 0;
            break;
    }
    
    return [UIColor colorWithRed:(CGFloat)r / 255.0 green:(CGFloat)g / 255.0 blue:(CGFloat)b / 255.0 alpha:(CGFloat)a / 255.0];
}

- (NSString *)colorToHex:(UIColor *)color {
    // Get the color components from cgColor
    const CGFloat *components = CGColorGetComponents(color.CGColor);
    
    if (components == NULL) {
        return nil;
    }
    
    // Extract red, green, and blue components
    CGFloat red = components[0];
    CGFloat green = components[1];
    CGFloat blue = components[2];
    
    // Convert the components to hex string
    NSString *hexString = [NSString stringWithFormat:@"%02lX%02lX%02lX",
                           lroundf(red * 255),
                           lroundf(green * 255),
                           lroundf(blue * 255)];
    
    return hexString;
}

// Parses "#RGB", "#ARGB", "#RRGGBB", or "#AARRGGBB" (alpha first when present).
// Returns nil for empty or invalid input.
- (UIColor * _Nullable)colorFromHexOrNil:(NSString * _Nullable)raw
{
    if (raw == nil) { return nil; }

    // Trim whitespace/newlines
    NSString *s = [raw stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (s.length == 0) { return nil; }

    // Strip standard prefixes
    if ([s hasPrefix:@"#"]) {
        s = [s substringFromIndex:1];
    } else if ([[s lowercaseString] hasPrefix:@"0x"]) {
        s = [s substringFromIndex:2];
    }

    // Accept only 3, 4, 6, 8 characters
    NSUInteger len = s.length;
    if (!(len == 3 || len == 4 || len == 6 || len == 8)) {
        return nil;
    }

    // Ensure all characters are hex digits
    NSCharacterSet *nonHex = [[NSCharacterSet characterSetWithCharactersInString:@"0123456789abcdefABCDEF"] invertedSet];
    if ([s rangeOfCharacterFromSet:nonHex].location != NSNotFound) {
        return nil;
    }

    // Parse the entire string as hex
    unsigned long long value = 0;
    NSScanner *scanner = [NSScanner scannerWithString:s];
    scanner.charactersToBeSkipped = nil;
    if (![scanner scanHexLongLong:&value] || scanner.scanLocation != s.length) {
        return nil;
    }

    // Decompose into ARGB depending on length
    unsigned long long a, r, g, b;
    switch (len) {
        case 3: // #RGB (12-bit)
            a = 255;
            r = ((value >> 8) & 0xF) * 17;
            g = ((value >> 4) & 0xF) * 17;
            b = ( value        & 0xF) * 17;
            break;
        case 4: // #ARGB (16-bit)
            a = ((value >> 12) & 0xF) * 17;
            r = ((value >>  8) & 0xF) * 17;
            g = ((value >>  4) & 0xF) * 17;
            b = ( value         & 0xF) * 17;
            break;
        case 6: // #RRGGBB (24-bit)
            a = 255;
            r = (value >> 16) & 0xFF;
            g = (value >>  8) & 0xFF;
            b =  value        & 0xFF;
            break;
        case 8: // #AARRGGBB (32-bit)
            a = (value >> 24) & 0xFF;
            r = (value >> 16) & 0xFF;
            g = (value >>  8) & 0xFF;
            b =  value        & 0xFF;
            break;
        default:
            return nil; // unreachable due to guard
    }

    return [UIColor colorWithRed:(CGFloat)r / 255.0
                           green:(CGFloat)g / 255.0
                            blue:(CGFloat)b / 255.0
                           alpha:(CGFloat)a / 255.0];
}

// Decode a Base64 image string safely
- (UIImage *)imageFromBase64String:(NSString *)base64 {
    if (![base64 isKindOfClass:[NSString class]]) return nil;
    if (base64.length == 0) return nil;

    // Strip data URL prefix if present
    NSRange comma = [base64 rangeOfString:@","];
    NSString *payload = (comma.location != NSNotFound) ? [base64 substringFromIndex:comma.location + 1] : base64;

    NSData *data = [[NSData alloc] initWithBase64EncodedString:payload
                                                       options:NSDataBase64DecodingIgnoreUnknownCharacters];
    if (!data) return nil;

    UIImage *image = [UIImage imageWithData:data];
    return image;
}


// MARK: BarkoderErrors

- (NSString *)barkoderErrorCode:(BarkoderErrors)error {
    switch (error) {
        case BARKODER_VIEW_DESTROYED:
            return @"1";
        case INVALID_RESOLUTION:
            return @"2";
        case THREADS_LIMIT_NOT_SET:
            return @"3";
        case ROI_NOT_SET:
            return @"4";
        case COLOR_NOT_SET:
            return @"5";
        case BARCODE_TYPE_NOT_FOUNDED:
            return @"6";
        case BARCODE_TYPE_NOT_SUPPORTED:
            return @"7";
        case DECODING_SPEED_NOT_FOUNDED:
            return @"8";
        case FORMATTING_TYPE_NOT_FOUNDED:
            return @"9";
        case LENGTH_RANGE_NOT_VALID:
            return @"10";
        case CHECKSUM_TYPE_NOT_FOUNDED:
            return @"11";
        case BARKODER_CONFIG_IS_NOT_VALID:
            return @"12";
        case INVALID_CAMERA_POSITION:
            return @"13";
    }
}

- (NSString *)barkoderErorrMessage:(BarkoderErrors)error {
    switch (error) {
        case BARKODER_VIEW_DESTROYED:
            return @"BarkoderView is destroyed.";
        case INVALID_RESOLUTION:
            return @"Invalid resolution.";
        case THREADS_LIMIT_NOT_SET:
            return @"Threads limit is not set.";
        case ROI_NOT_SET:
            return @"Region Of Interest is not set.";
        case COLOR_NOT_SET:
            return @"Color is not set.";
        case BARCODE_TYPE_NOT_FOUNDED:
            return @"Barcode type can't be founded.";
        case BARCODE_TYPE_NOT_SUPPORTED:
            return @"Barcode type is not supported.";
        case DECODING_SPEED_NOT_FOUNDED:
            return @"Decoding speed value can't be founded.";
        case FORMATTING_TYPE_NOT_FOUNDED:
            return @"Formatting type can't be founded.";
        case LENGTH_RANGE_NOT_VALID:
            return @"Length range is not valid. Min must be > 0 and max must be >= min.";
        case CHECKSUM_TYPE_NOT_FOUNDED:
            return @"Checksum type can't be founded.";
        case BARKODER_CONFIG_IS_NOT_VALID:
            return @"";
        case INVALID_CAMERA_POSITION:
            return @"Invalid camera position";
        break;
    }
}

@end
