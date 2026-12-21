package com.barkoder.scanner;

import static android.content.ContentValues.TAG;

import android.content.Context;
import android.graphics.BitmapFactory;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

import org.apache.cordova.CordovaPlugin;
import org.apache.cordova.CallbackContext;
import org.apache.cordova.PluginResult;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

import com.barkoder.Barkoder;
import com.barkoder.BarkoderConfig;
import com.barkoder.BarkoderLog;
import com.barkoder.BarkoderView;

import com.barkoder.BarkoderHelper;
import com.barkoder.enums.BarkoderARHeaderShowMode;
import com.barkoder.enums.BarkoderARLocationType;
import com.barkoder.enums.BarkoderARMode;
import com.barkoder.enums.BarkoderCameraPosition;
import com.barkoder.enums.BarkoderResolution;
import com.barkoder.enums.BarkoderRoiCenterMark;
import com.barkoder.interfaces.BarkoderResultCallback;
import com.barkoder.overlaymanager.BarkoderAROverlayRefresh;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Map;
import java.util.HashMap;

/**
 * This class echoes a string called from JavaScript.
 */
public class BarkoderScanner extends CordovaPlugin implements BarkoderResultCallback {

  private CallbackContext resultCallbackContext;
  private BarkoderView barkoderView;
  Integer barkoderViewParentId;
  String licenseKey = "";

  @Override
  public boolean execute(String action, JSONArray args, CallbackContext callbackContext) throws JSONException {

    if (action.equals("initialize")) {
      this.initialize(args, callbackContext);
      return true;
    }
    if (action.equals("registerWithLicenseKey")) {
      this.registerWithLicenseKey(args, callbackContext);
      return true;
    }
    if (action.equals("setZoomFactor")) {
      this.setZoomFactor(args, callbackContext);
      return true;
    }
    if (action.equals("setFlashEnabled")) {
      this.setFlashEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setPreviewMirrored")) {
      this.setPreviewMirrored(args, callbackContext);
      return true;
    }
    if (action.equals("startCamera")) {
      this.startCamera(callbackContext);
      return true;
    }
    if (action.equals("startScanning")) {
      resultCallbackContext = callbackContext;
      this.startScanning(callbackContext);
      return true;
    }
    if (action.equals("stopScanning")) {
      this.stopScanning(callbackContext);
      return true;
    }
    if (action.equals("pauseScanning")) {
      this.pauseScanning(callbackContext);
      return true;
    }
    if (action.equals("freezeScanning")) {
      this.freezeScanning(callbackContext);
      return true;
    }
    if (action.equals("unfreezeScanning")) {
      this.unfreezeScanning(callbackContext);
      return true;
    }
    if (action.equals("captureImage")) {
      this.captureImage(callbackContext);
      return true;
    }
    if (action.equals("scanImage")) {
      this.scanImage(args, callbackContext);
      return true;
    }
    if (action.equals("setLocationLineColor")) {
      this.setLocationLineColor(args, callbackContext);
      return true;
    }
    if (action.equals("setLocationLineWidth")) {
      this.setLocationLineWidth(args, callbackContext);
      return true;
    }
    if (action.equals("setRoiLineColor")) {
      this.setRoiLineColor(args, callbackContext);
      return true;
    }
    if (action.equals("setRoiLineWidth")) {
      this.setRoiLineWidth(args, callbackContext);
      return true;
    }
    if (action.equals("setRoiOverlayBackgroundColor")) {
      this.setRoiOverlayBackgroundColor(args, callbackContext);
      return true;
    }
    if (action.equals("setCloseSessionOnResultEnabled")) {
      this.setCloseSessionOnResultEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setImageResultEnabled")) {
      this.setImageResultEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setLocationInImageResultEnabled")) {
      this.setLocationInImageResultEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setRegionOfInterest")) {
      this.setRegionOfInterest(args, callbackContext);
      return true;
    }
    if (action.equals("setThreadsLimit")) {
      this.setThreadsLimit(args, callbackContext);
      return true;
    }
    if (action.equals("setLocationInPreviewEnabled")) {
      this.setLocationInPreviewEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setPinchToZoomEnabled")) {
      this.setPinchToZoomEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setRegionOfInterestVisible")) {
      this.setRegionOfInterestVisible(args, callbackContext);
      return true;
    }
    if (action.equals("setBarkoderResolution")) {
      this.setBarkoderResolution(args, callbackContext);
      return true;
    }
    if (action.equals("setRoiCenterMark")) {
      this.setRoiCenterMark(args, callbackContext);
      return true;
    }
    if (action.equals("setBeepOnSuccessEnabled")) {
      this.setBeepOnSuccessEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setVibrateOnSuccessEnabled")) {
      this.setVibrateOnSuccessEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("showLogMessages")) {
      this.showLogMessages(args, callbackContext);
      return true;
    }
    if (action.equals("setBarcodeTypeLengthRange")) {
      this.setBarcodeTypeLengthRange(args, callbackContext);
      return true;
    }
    if (action.equals("setEncodingCharacterSet")) {
      this.setEncodingCharacterSet(args, callbackContext);
      return true;
    }
    if (action.equals("setDecodingSpeed")) {
      this.setDecodingSpeed(args, callbackContext);
      return true;
    }
    if (action.equals("setFormattingType")) {
      this.setFormattingType(args, callbackContext);
      return true;
    }
    if (action.equals("setCode11ChecksumType")) {
      this.setCode11ChecksumType(args, callbackContext);
      return true;
    }
    if (action.equals("setMsiChecksumType")) {
      this.setMsiChecksumType(args, callbackContext);
      return true;
    }
    if (action.equals("setCode39ChecksumType")) {
      this.setCode39ChecksumType(args, callbackContext);
      return true;
    }
    if (action.equals("setBarcodeTypeEnabled")) {
      this.setBarcodeTypeEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setMulticodeCachingEnabled")) {
      this.setMulticodeCachingEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setMulticodeCachingDuration")) {
      this.setMulticodeCachingDuration(args, callbackContext);
      return true;
    }
    if (action.equals("setMaximumResultsCount")) {
      this.setMaximumResultsCount(args, callbackContext);
      return true;
    }
    if (action.equals("setBarcodeThumbnailOnResultEnabled")) {
      this.setBarcodeThumbnailOnResultEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setThresholdBetweenDuplicatesScans")) {
      this.setThresholdBetweenDuplicatesScans(args, callbackContext);
      return true;
    }
    if (action.equals("setResultConfirmationCount")) {
      this.setResultConfirmationCount(args, callbackContext);
      return true;
    }
    if (action.equals("setResultConfirmationTimeoutMs")) {
      this.setResultConfirmationTimeoutMs(args, callbackContext);
      return true;
    }
    if (action.equals("setResultConfirmationMinDurationMs")) {
      this.setResultConfirmationMinDurationMs(args, callbackContext);
      return true;
    }
    if (action.equals("setUpcEanDeblurEnabled")) {
      this.setUpcEanDeblurEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setMisshaped1DEnabled")) {
      this.setMisshaped1DEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setEnableVINRestrictions")) {
      this.setEnableVINRestrictions(args, callbackContext);
      return true;
    }
    if (action.equals("setDatamatrixDpmModeEnabled")) {
      this.setDatamatrixDpmModeEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setQrDpmModeEnabled")) {
      this.setQrDpmModeEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setQrMicroDpmModeEnabled")) {
      this.setQrMicroDpmModeEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setQrMultiPartMergeEnabled")) {
      this.setQrMultiPartMergeEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setMatchFilter")) {
      this.setMatchFilter(args, callbackContext);
      return true;
    }
    if (action.equals("setReturnOnlyMatchedResults")) {
      this.setReturnOnlyMatchedResults(args, callbackContext);
      return true;
    }
    if (action.equals("configureBarkoder")) {
      this.configureBarkoder(args, callbackContext);
      return true;
    }
    if (action.equals("setIdDocumentMasterChecksumEnabled")) {
      this.setIdDocumentMasterChecksumEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setUPCEexpandToUPCA")) {
      this.setUPCEexpandToUPCA(args, callbackContext);
      return true;
    }
    if (action.equals("setUPCE1expandToUPCA")) {
      this.setUPCE1expandToUPCA(args, callbackContext);
      return true;
    }
    if (action.equals("setCustomOption")) {
      this.setCustomOption(args, callbackContext);
      return true;
    }
    if (action.equals("setCustomOptionGlobal")) {
      this.setCustomOptionGlobal(args, callbackContext);
      return true;
    }
    if (action.equals("setScanningIndicatorColor")) {
      this.setScanningIndicatorColor(args, callbackContext);
      return true;
    }
    if (action.equals("setScanningIndicatorWidth")) {
      this.setScanningIndicatorWidth(args, callbackContext);
      return true;
    }
    if (action.equals("setScanningIndicatorAnimation")) {
      this.setScanningIndicatorAnimation(args, callbackContext);
      return true;
    }
    if (action.equals("setScanningIndicatorAlwaysVisible")) {
      this.setScanningIndicatorAlwaysVisible(args, callbackContext);
      return true;
    }
    if (action.equals("setDynamicExposure")) {
      this.setDynamicExposure(args, callbackContext);
      return true;
    }
    if (action.equals("setExposureCompensationSequence")) {
      this.setExposureCompensationSequence(args, callbackContext);
      return true;
    }
    if (action.equals("setCentricFocusAndExposure")) {
      this.setCentricFocusAndExposure(args, callbackContext);
      return true;
    }
    if (action.equals("setEnableComposite")) {
      this.setEnableComposite(args, callbackContext);
      return true;
    }
    if (action.equals("setVideoStabilization")) {
      this.setVideoStabilization(args, callbackContext);
      return true;
    }
    if (action.equals("setCamera")) {
      this.setCamera(args, callbackContext);
      return true;
    }
    if (action.equals("setShowDuplicatesLocations")) {
      this.setShowDuplicatesLocations(args, callbackContext);
      return true;
    }
    if (action.equals("setARMode")) {
      this.setARMode(args, callbackContext);
      return true;
    }
    if (action.equals("setARResultDisappearanceDelayMs")) {
      this.setARResultDisappearanceDelayMs(args, callbackContext);
      return true;
    }
    if (action.equals("setARLocationTransitionSpeed")) {
      this.setARLocationTransitionSpeed(args, callbackContext);
      return true;
    }
    if (action.equals("setAROverlayRefresh")) {
      this.setAROverlayRefresh(args, callbackContext);
      return true;
    }
    if (action.equals("setARSelectedLocationColor")) {
      this.setARSelectedLocationColor(args, callbackContext);
      return true;
    }
    if (action.equals("setARNonSelectedLocationColor")) {
      this.setARNonSelectedLocationColor(args, callbackContext);
      return true;
    }
    if (action.equals("setARSelectedLocationLineWidth")) {
      this.setARSelectedLocationLineWidth(args, callbackContext);
      return true;
    }
    if (action.equals("setARNonSelectedLocationLineWidth")) {
      this.setARNonSelectedLocationLineWidth(args, callbackContext);
      return true;
    }
    if (action.equals("setARLocationType")) {
      this.setARLocationType(args, callbackContext);
      return true;
    }
    if (action.equals("setARDoubleTapToFreezeEnabled")) {
      this.setARDoubleTapToFreezeEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setARImageResultEnabled")) {
      this.setARImageResultEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setARBarcodeThumbnailOnResultEnabled")) {
      this.setARBarcodeThumbnailOnResultEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("setARResultLimit")) {
      this.setARResultLimit(args, callbackContext);
      return true;
    }
    if (action.equals("setARContinueScanningOnLimit")) {
      this.setARContinueScanningOnLimit(args, callbackContext);
      return true;
    }
    if (action.equals("setAREmitResultsAtSessionEndOnly")) {
      this.setAREmitResultsAtSessionEndOnly(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderHeight")) {
      this.setARHeaderHeight(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderShowMode")) {
      this.setARHeaderShowMode(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderMaxTextHeight")) {
      this.setARHeaderMaxTextHeight(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderMinTextHeight")) {
      this.setARHeaderMinTextHeight(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderTextColorSelected")) {
      this.setARHeaderTextColorSelected(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderTextColorNonSelected")) {
      this.setARHeaderTextColorNonSelected(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderHorizontalTextMargin")) {
      this.setARHeaderHorizontalTextMargin(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderVerticalTextMargin")) {
      this.setARHeaderVerticalTextMargin(args, callbackContext);
      return true;
    }
    if (action.equals("setARHeaderTextFormat")) {
      this.setARHeaderTextFormat(args, callbackContext);
      return true;
    }
    if (action.equals("setARReturnOnlyMatchedResults")) {
      this.setARReturnOnlyMatchedResults(args, callbackContext);
      return true;
    }
    if (action.equals("setARDisplayOnlyMatchedResults")) {
      this.setARDisplayOnlyMatchedResults(args, callbackContext);
      return true;
    }
    if (action.equals("configureCloseButton")) {
      this.configureCloseButton(args, callbackContext);
      return true;
    }
    if (action.equals("configureFlashButton")) {
      this.configureFlashButton(args, callbackContext);
      return true;
    }
    if (action.equals("configureZoomButton")) {
      this.configureZoomButton(args, callbackContext);
      return true;
    }
    if (action.equals("selectVisibleBarcodes")) {
      this.selectVisibleBarcodes(callbackContext);
      return true;
    }
    if (action.equals("resetARCache")) {
      this.resetARCache(callbackContext);
      return true;
    }
    if (action.equals("setPowerSavingMode")) {
      this.setPowerSavingMode(args, callbackContext);
      return true;
    }
    if (action.equals("isFlashAvailable")) {
      this.isFlashAvailable(callbackContext);
      return true;
    }
    if (action.equals("isPreviewMirrored")) {
      this.isPreviewMirrored(callbackContext);
      return true;
    }
    if (action.equals("isCloseSessionOnResultEnabled")) {
      this.isCloseSessionOnResultEnabled(callbackContext);
      return true;
    }
    if (action.equals("isImageResultEnabled")) {
      this.isImageResultEnabled(callbackContext);
      return true;
    }
    if (action.equals("isLocationInImageResultEnabled")) {
      this.isLocationInImageResultEnabled(callbackContext);
      return true;
    }
    if (action.equals("isLocationInPreviewEnabled")) {
      this.isLocationInPreviewEnabled(callbackContext);
      return true;
    }
    if (action.equals("isPinchToZoomEnabled")) {
      this.isPinchToZoomEnabled(callbackContext);
      return true;
    }
    if (action.equals("isRegionOfInterestVisible")) {
      this.isRegionOfInterestVisible(callbackContext);
      return true;
    }
    if (action.equals("isBeepOnSuccessEnabled")) {
      this.isBeepOnSuccessEnabled(callbackContext);
      return true;
    }
    if (action.equals("isVibrateOnSuccessEnabled")) {
      this.isVibrateOnSuccessEnabled(callbackContext);
      return true;
    }
    if (action.equals("getVersion")) {
      this.getVersion(callbackContext);
      return true;
    }
    if (action.equals("getLibVersion")) {
      this.getLibVersion(callbackContext);
      return true;
    }
    if (action.equals("getLocationLineColorHex")) {
      this.getLocationLineColorHex(callbackContext);
      return true;
    }
    if (action.equals("getRoiLineColorHex")) {
      this.getRoiLineColorHex(callbackContext);
      return true;
    }
    if (action.equals("getRoiOverlayBackgroundColorHex")) {
      this.getRoiOverlayBackgroundColorHex(callbackContext);
      return true;
    }
    if (action.equals("getMaxZoomFactor")) {
      this.getMaxZoomFactor(callbackContext);
      return true;
    }
    if (action.equals("getCurrentZoomFactor")) {
      this.getCurrentZoomFactor(callbackContext);
      return true;
    }
    if (action.equals("getLocationLineWidth")) {
      this.getLocationLineWidth(callbackContext);
      return true;
    }
    if (action.equals("getRoiLineWidth")) {
      this.getRoiLineWidth(callbackContext);
      return true;
    }
    if (action.equals("getRegionOfInterest")) {
      this.getRegionOfInterest(callbackContext);
      return true;
    }
    if (action.equals("getBarcodeTypeLengthRange")) {
      this.getBarcodeTypeLengthRange(args, callbackContext);
      return true;
    }
    if (action.equals("getMsiChecksumType")) {
      this.getMsiChecksumType(callbackContext);
      return true;
    }
    if (action.equals("getCode39ChecksumType")) {
      this.getCode39ChecksumType(callbackContext);
      return true;
    }
    if (action.equals("getCode11ChecksumType")) {
      this.getCode11ChecksumType(callbackContext);
      return true;
    }
    if (action.equals("getEncodingCharacterSet")) {
      this.getEncodingCharacterSet(callbackContext);
      return true;
    }
    if (action.equals("getDecodingSpeed")) {
      this.getDecodingSpeed(callbackContext);
      return true;
    }
    if (action.equals("getFormattingType")) {
      this.getFormattingType(callbackContext);
      return true;
    }
    if (action.equals("getThreadsLimit")) {
      this.getThreadsLimit(callbackContext);
      return true;
    }
    if (action.equals("getMaximumResultsCount")) {
      this.getMaximumResultsCount(callbackContext);
      return true;
    }
    if (action.equals("isBarcodeTypeEnabled")) {
      this.isBarcodeTypeEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("getMulticodeCachingEnabled")) {
      this.getMulticodeCachingEnabled(callbackContext);
      return true;
    }
    if (action.equals("getMulticodeCachingDuration")) {
      this.getMulticodeCachingDuration(callbackContext);
      return true;
    }
    if (action.equals("isUpcEanDeblurEnabled")) {
      this.isUpcEanDeblurEnabled(callbackContext);
      return true;
    }
    if (action.equals("isMisshaped1DEnabled")) {
      this.isMisshaped1DEnabled(callbackContext);
      return true;
    }
    if (action.equals("isBarcodeThumbnailOnResultEnabled")) {
      this.isBarcodeThumbnailOnResultEnabled(callbackContext);
      return true;
    }
    if (action.equals("getThresholdBetweenDuplicatesScans")) {
      this.getThresholdBetweenDuplicatesScans(callbackContext);
      return true;
    }
    if (action.equals("getResultConfirmationCount")) {
      this.getResultConfirmationCount(callbackContext);
      return true;
    }
    if (action.equals("getResultConfirmationTimeoutMs")) {
      this.getResultConfirmationTimeoutMs(callbackContext);
      return true;
    }
    if (action.equals("getResultConfirmationMinDurationMs")) {
      this.getResultConfirmationMinDurationMs(callbackContext);
      return true;
    }
    if (action.equals("isVINRestrictionsEnabled")) {
      this.isVINRestrictionsEnabled(callbackContext);
      return true;
    }
    if (action.equals("getBarkoderResolution")) {
      this.getBarkoderResolution(callbackContext);
      return true;
    }
    if (action.equals("getRoiCenterMark")) {
      this.getRoiCenterMark(callbackContext);
      return true;
    }
    if (action.equals("isDatamatrixDpmModeEnabled")) {
      this.isDatamatrixDpmModeEnabled(callbackContext);
      return true;
    }
    if (action.equals("isQrDpmModeEnabled")) {
      this.isQrDpmModeEnabled(callbackContext);
      return true;
    }
    if (action.equals("isQrMicroDpmModeEnabled")) {
      this.isQrMicroDpmModeEnabled(callbackContext);
      return true;
    }
    if (action.equals("isQrMultiPartMergeEnabled")) {
      this.isQrMultiPartMergeEnabled(callbackContext);
      return true;
    }
    if (action.equals("isIdDocumentMasterChecksumEnabled")) {
      this.isIdDocumentMasterChecksumEnabled(callbackContext);
      return true;
    }
    if (action.equals("getScanningIndicatorColorHex")) {
      this.getScanningIndicatorColorHex(callbackContext);
      return true;
    }
    if (action.equals("getScanningIndicatorWidth")) {
      this.getScanningIndicatorWidth(callbackContext);
      return true;
    }
    if (action.equals("getScanningIndicatorAnimation")) {
      this.getScanningIndicatorAnimation(callbackContext);
      return true;
    }
    if (action.equals("isScanningIndicatorAlwaysVisible")) {
      this.isScanningIndicatorAlwaysVisible(callbackContext);
      return true;
    }
    if (action.equals("getShowDuplicatesLocations")) {
      this.getShowDuplicatesLocations(callbackContext);
      return true;
    }
    if (action.equals("getARMode")) {
      this.getARMode(callbackContext);
      return true;
    }
    if (action.equals("getARResultDisappearanceDelayMs")) {
      this.getARResultDisappearanceDelayMs(callbackContext);
      return true;
    }
    if (action.equals("getARLocationTransitionSpeed")) {
      this.getARLocationTransitionSpeed(callbackContext);
      return true;
    }
    if (action.equals("getAROverlayRefresh")) {
      this.getAROverlayRefresh(callbackContext);
      return true;
    }
    if (action.equals("getARSelectedLocationColor")) {
      this.getARSelectedLocationColor(callbackContext);
      return true;
    }
    if (action.equals("getARNonSelectedLocationColor")) {
      this.getARNonSelectedLocationColor(callbackContext);
      return true;
    }
    if (action.equals("getARSelectedLocationLineWidth")) {
      this.getARSelectedLocationLineWidth(callbackContext);
      return true;
    }
    if (action.equals("getARNonSelectedLocationLineWidth")) {
      this.getARNonSelectedLocationLineWidth(callbackContext);
      return true;
    }
    if (action.equals("getARLocationType")) {
      this.getARLocationType(callbackContext);
      return true;
    }
    if (action.equals("isARDoubleTapToFreezeEnabled")) {
      this.isARDoubleTapToFreezeEnabled(callbackContext);
      return true;
    }
    if (action.equals("isARImageResultEnabled")) {
      this.isARImageResultEnabled(callbackContext);
      return true;
    }
    if (action.equals("isARBarcodeThumbnailOnResultEnabled")) {
      this.isARBarcodeThumbnailOnResultEnabled(callbackContext);
      return true;
    }
    if (action.equals("getARResultLimit")) {
      this.getARResultLimit(callbackContext);
      return true;
    }
    if (action.equals("getARContinueScanningOnLimit")) {
      this.getARContinueScanningOnLimit(callbackContext);
      return true;
    }
    if (action.equals("getAREmitResultsAtSessionEndOnly")) {
      this.getAREmitResultsAtSessionEndOnly(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderHeight")) {
      this.getARHeaderHeight(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderShowMode")) {
      this.getARHeaderShowMode(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderMaxTextHeight")) {
      this.getARHeaderMaxTextHeight(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderMinTextHeight")) {
      this.getARHeaderMinTextHeight(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderTextColorSelected")) {
      this.getARHeaderTextColorSelected(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderTextColorNonSelected")) {
      this.getARHeaderTextColorNonSelected(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderHorizontalTextMargin")) {
      this.getARHeaderHorizontalTextMargin(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderVerticalTextMargin")) {
      this.getARHeaderVerticalTextMargin(callbackContext);
      return true;
    }
    if (action.equals("getARHeaderTextFormat")) {
      this.getARHeaderTextFormat(callbackContext);
      return true;
    }
    if (action.equals("getARReturnOnlyMatchedResults")) {
      this.getARReturnOnlyMatchedResults(callbackContext);
      return true;
    }
    if (action.equals("getARDisplayOnlyMatchedResults")) {
      this.getARDisplayOnlyMatchedResults(callbackContext);
      return true;
    }
    if (action.equals("getPowerSavingMode")) {
      this.getPowerSavingMode(callbackContext);
      return true;
    }
    if (action.equals("getDeviceId")) {
      this.getDeviceId(callbackContext);
      return true;
    }
    if (action.equals("getMatchFilter")) {
      this.getMatchFilter(callbackContext);
      return true;
    }
    if (action.equals("getReturnOnlyMatchedResults")) {
      this.getReturnOnlyMatchedResults(callbackContext);
      return true;
    }
    if (action.equals("setLocationCornerRadius")) {
      this.setLocationCornerRadius(args, callbackContext);
      return true;
    }
    if (action.equals("getLocationCornerRadius")) {
      this.getLocationCornerRadius(callbackContext);
      return true;
    }
    if (action.equals("setShowFrameCandidates")) {
      this.setShowFrameCandidates(args, callbackContext);
      return true;
    }
    if (action.equals("getShowFrameCandidates")) {
      this.getShowFrameCandidates(callbackContext);
      return true;
    }
    if (action.equals("setAutoBoostEnabled")) {
      this.setAutoBoostEnabled(args, callbackContext);
      return true;
    }
    if (action.equals("isAutoBoostEnabled")) {
      this.isAutoBoostEnabled(callbackContext);
      return true;
    }
    if (action.equals("setResultConfirmationResetOnNewBarcodeMs")) {
      this.setResultConfirmationResetOnNewBarcodeMs(args, callbackContext);
      return true;
    }
    if (action.equals("getResultConfirmationResetOnNewBarcodeMs")) {
      this.getResultConfirmationResetOnNewBarcodeMs(callbackContext);
      return true;
    }
    if (action.equals("setScanLayout")) {
      this.setScanLayout(args, callbackContext);
      return true;
    }
    if (action.equals("getScanLayout")) {
      this.getScanLayout(callbackContext);
      return true;
    }
    if (action.equals("setARUseGyroscope")) {
      this.setARUseGyroscope(args, callbackContext);
      return true;
    }
    if (action.equals("getARUseGyroscope")) {
      this.getARUseGyroscope(callbackContext);
      return true;
    }
    if (action.equals("setARHideOutsideScanArea")) {
      this.setARHideOutsideScanArea(args, callbackContext);
      return true;
    }
    if (action.equals("getARHideOutsideScanArea")) {
      this.getARHideOutsideScanArea(callbackContext);
      return true;
    }
    if (action.equals("setARCornerRadius")) {
      this.setARCornerRadius(args, callbackContext);
      return true;
    }
    if (action.equals("getARCornerRadius")) {
      this.getARCornerRadius(callbackContext);
      return true;
    }
    if (action.equals("setARScanLayoutAutoAccept")) {
      this.setARScanLayoutAutoAccept(args, callbackContext);
      return true;
    }
    if (action.equals("getARScanLayoutAutoAccept")) {
      this.getARScanLayoutAutoAccept(callbackContext);
      return true;
    }
    if (action.equals("setARScanLayoutTextInside")) {
      this.setARScanLayoutTextInside(args, callbackContext);
      return true;
    }
    if (action.equals("getARScanLayoutTextInside")) {
      this.getARScanLayoutTextInside(callbackContext);
      return true;
    }
    if (action.equals("setARLocationTransitionAcceleration")) {
      this.setARLocationTransitionAcceleration(args, callbackContext);
      return true;
    }
    if (action.equals("getARLocationTransitionAcceleration")) {
      this.getARLocationTransitionAcceleration(callbackContext);
      return true;
    }
    if (action.equals("setARLocationTransitionDeceleration")) {
      this.setARLocationTransitionDeceleration(args, callbackContext);
      return true;
    }
    if (action.equals("getARLocationTransitionDeceleration")) {
      this.getARLocationTransitionDeceleration(callbackContext);
      return true;
    }
    if (action.equals("setARAppearDurationMs")) {
      this.setARAppearDurationMs(args, callbackContext);
      return true;
    }
    if (action.equals("getARAppearDurationMs")) {
      this.getARAppearDurationMs(callbackContext);
      return true;
    }
    if (action.equals("setARAppearStartPercent")) {
      this.setARAppearStartPercent(args, callbackContext);
      return true;
    }
    if (action.equals("getARAppearStartPercent")) {
      this.getARAppearStartPercent(callbackContext);
      return true;
    }
    if (action.equals("setARAppearCurve")) {
      this.setARAppearCurve(args, callbackContext);
      return true;
    }
    if (action.equals("getARAppearCurve")) {
      this.getARAppearCurve(callbackContext);
      return true;
    }
    if (action.equals("setARRevealMaxSpeedPercent")) {
      this.setARRevealMaxSpeedPercent(args, callbackContext);
      return true;
    }
    if (action.equals("getARRevealMaxSpeedPercent")) {
      this.getARRevealMaxSpeedPercent(callbackContext);
      return true;
    }
    if (action.equals("setARGlideMaxJump")) {
      this.setARGlideMaxJump(args, callbackContext);
      return true;
    }
    if (action.equals("getARGlideMaxJump")) {
      this.getARGlideMaxJump(callbackContext);
      return true;
    }
    if (action.equals("setARSkipTrackedRegions")) {
      this.setARSkipTrackedRegions(args, callbackContext);
      return true;
    }
    if (action.equals("getARSkipTrackedRegions")) {
      this.getARSkipTrackedRegions(callbackContext);
      return true;
    }
    if (action.equals("setARSkipRefreshMs")) {
      this.setARSkipRefreshMs(args, callbackContext);
      return true;
    }
    if (action.equals("getARSkipRefreshMs")) {
      this.getARSkipRefreshMs(callbackContext);
      return true;
    }
    if (action.equals("setARSkipMaxResults")) {
      this.setARSkipMaxResults(args, callbackContext);
      return true;
    }
    if (action.equals("getARSkipMaxResults")) {
      this.getARSkipMaxResults(callbackContext);
      return true;
    }
    if (action.equals("setARSkipMaxSpeedPercent")) {
      this.setARSkipMaxSpeedPercent(args, callbackContext);
      return true;
    }
    if (action.equals("getARSkipMaxSpeedPercent")) {
      this.getARSkipMaxSpeedPercent(callbackContext);
      return true;
    }
    if (action.equals("setARSkipLookWhileMoving")) {
      this.setARSkipLookWhileMoving(args, callbackContext);
      return true;
    }
    if (action.equals("getARSkipLookWhileMoving")) {
      this.getARSkipLookWhileMoving(callbackContext);
      return true;
    }
    if (action.equals("setARShowSkippedShade")) {
      this.setARShowSkippedShade(args, callbackContext);
      return true;
    }
    if (action.equals("getARShowSkippedShade")) {
      this.getARShowSkippedShade(callbackContext);
      return true;
    }
    if (action.equals("setARPredictionMaxMs")) {
      this.setARPredictionMaxMs(args, callbackContext);
      return true;
    }
    if (action.equals("getARPredictionMaxMs")) {
      this.getARPredictionMaxMs(callbackContext);
      return true;
    }
    if (action.equals("setARDecodingTimeoutMs")) {
      this.setARDecodingTimeoutMs(args, callbackContext);
      return true;
    }
    if (action.equals("getARDecodingTimeoutMs")) {
      this.getARDecodingTimeoutMs(callbackContext);
      return true;
    }
    if (action.equals("setQrEffort")) {
      this.setQrEffort(args, callbackContext);
      return true;
    }
    if (action.equals("getQrEffort")) {
      this.getQrEffort(callbackContext);
      return true;
    }
    if (action.equals("setQrSmartGrid")) {
      this.setQrSmartGrid(args, callbackContext);
      return true;
    }
    if (action.equals("getQrSmartGrid")) {
      this.getQrSmartGrid(callbackContext);
      return true;
    }
    if (action.equals("setQrDeblur")) {
      this.setQrDeblur(args, callbackContext);
      return true;
    }
    if (action.equals("getQrDeblur")) {
      this.getQrDeblur(callbackContext);
      return true;
    }
    if (action.equals("setDatamatrixEffort")) {
      this.setDatamatrixEffort(args, callbackContext);
      return true;
    }
    if (action.equals("getDatamatrixEffort")) {
      this.getDatamatrixEffort(callbackContext);
      return true;
    }
    if (action.equals("setDatamatrixSmartGrid")) {
      this.setDatamatrixSmartGrid(args, callbackContext);
      return true;
    }
    if (action.equals("getDatamatrixSmartGrid")) {
      this.getDatamatrixSmartGrid(callbackContext);
      return true;
    }
    if (action.equals("setDatamatrixDeblur")) {
      this.setDatamatrixDeblur(args, callbackContext);
      return true;
    }
    if (action.equals("getDatamatrixDeblur")) {
      this.getDatamatrixDeblur(callbackContext);
      return true;
    }
    if (action.equals("setPdf417Effort")) {
      this.setPdf417Effort(args, callbackContext);
      return true;
    }
    if (action.equals("getPdf417Effort")) {
      this.getPdf417Effort(callbackContext);
      return true;
    }
    if (action.equals("setPdf417Deblur")) {
      this.setPdf417Deblur(args, callbackContext);
      return true;
    }
    if (action.equals("getPdf417Deblur")) {
      this.getPdf417Deblur(callbackContext);
      return true;
    }
    if (action.equals("setAztecSmartGrid")) {
      this.setAztecSmartGrid(args, callbackContext);
      return true;
    }
    if (action.equals("getAztecSmartGrid")) {
      this.getAztecSmartGrid(callbackContext);
      return true;
    }
    if (action.equals("setAztecDeblur")) {
      this.setAztecDeblur(args, callbackContext);
      return true;
    }
    if (action.equals("getAztecDeblur")) {
      this.getAztecDeblur(callbackContext);
      return true;
    }
    if (action.equals("setCode128Deblur")) {
      this.setCode128Deblur(args, callbackContext);
      return true;
    }
    if (action.equals("getCode128Deblur")) {
      this.getCode128Deblur(callbackContext);
      return true;
    }
    if (action.equals("setDecodingTimeoutMs")) {
      this.setDecodingTimeoutMs(args, callbackContext);
      return true;
    }
    if (action.equals("getDecodingTimeoutMs")) {
      this.getDecodingTimeoutMs(callbackContext);
      return true;
    }
    if (action.equals("checkScanLayout")) {
      this.checkScanLayout(args, callbackContext);
      return true;
    }
    if (action.equals("resetScanLayout")) {
      this.resetScanLayout(args, callbackContext);
      return true;
    }
    if (action.equals("acceptScanLayout")) {
      this.acceptScanLayout(args, callbackContext);
      return true;
    }
    if (action.equals("configureScanLayoutButtons")) {
      this.configureScanLayoutButtons(args, callbackContext);
      return true;
    }
    if (action.equals("setRoiExposureMetering")) {
      this.setRoiExposureMetering(args, callbackContext);
      return true;
    }
    if (action.equals("setOcrTextLanguages")) {
      this.setOcrTextLanguages(args, callbackContext);
      return true;
    }
    if (action.equals("addMLModelFile")) {
      this.addMLModelFile(args, callbackContext);
      return true;
    }
    if (action.equals("addMLModelData")) {
      this.addMLModelData(args, callbackContext);
      return true;
    }
    if (action.equals("addMLModelFolder")) {
      this.addMLModelFolder(args, callbackContext);
      return true;
    }
    if (action.equals("setMLModel")) {
      this.setMLModel(args, callbackContext);
      return true;
    }
    if (action.equals("setMLModelByName")) {
      this.setMLModelByName(args, callbackContext);
      return true;
    }
    if (action.equals("getMLModelCount")) {
      this.getMLModelCount(args, callbackContext);
      return true;
    }
    if (action.equals("getMLModelInfo")) {
      this.getMLModelInfo(args, callbackContext);
      return true;
    }
    if (action.equals("getMLModel")) {
      this.getMLModel(args, callbackContext);
      return true;
    }
    if (action.equals("setBarcodeTypeDecodingMethod")) {
      this.setBarcodeTypeDecodingMethod(args, callbackContext);
      return true;
    }
    if (action.equals("getBarcodeTypeDecodingMethod")) {
      this.getBarcodeTypeDecodingMethod(args, callbackContext);
      return true;
    }
    if (action.equals("setCustomOptionString")) {
      this.setCustomOptionString(args, callbackContext);
      return true;
    }
    if (action.equals("getCustomOptionString")) {
      this.getCustomOptionString(args, callbackContext);
      return true;
    }
    if (action.equals("setGlobalOption")) {
      this.setGlobalOption(args, callbackContext);
      return true;
    }
    if (action.equals("getGlobalOption")) {
      this.getGlobalOption(args, callbackContext);
      return true;
    }
    if (action.equals("addMLModelAsset")) {
      this.addMLModelAsset(args, callbackContext);
      return true;
    }
    if (action.equals("addMLModelAssets")) {
      this.addMLModelAssets(args, callbackContext);
      return true;
    }
    if (action.equals("getOcrTextLanguages")) {
      this.getOcrTextLanguages(callbackContext);
      return true;
    }
    if (action.equals("getAvailableTextLanguages")) {
      this.getAvailableTextLanguages(callbackContext);
      return true;
    }
    return false;
  }

  private void initialize(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int width = args.getInt(0);
    int height = args.getInt(1);
    int x = args.getInt(2);
    int y = args.getInt(3);

    this.cordova.getActivity().runOnUiThread(() -> {
      FrameLayout barkoderViewParent = new FrameLayout(this.cordova.getContext());
      barkoderViewParentId = View.generateViewId();
      barkoderViewParent.setId(barkoderViewParentId);

      barkoderView = new BarkoderView(this.cordova.getContext());
      createBarkoderConfig(this.cordova.getContext());

      FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(getScaledPixels(width), getScaledPixels(height));
      lp.topMargin = getScaledPixels(y);
      lp.leftMargin = getScaledPixels(x);

      barkoderView.setLayoutParams(lp);

      barkoderViewParent.addView(barkoderView);

      ((ViewGroup) webView.getView().getParent()).addView(barkoderViewParent);
    });

    callbackContext.success("BarkoderView initialized: " + width + " " + height + " " + x + " " + y);
  }

  public void createBarkoderConfig(Context context) {
    // In order to perform scanning, config property need to be set before
    // If license key is not valid you will receive results with asterisks inside
    barkoderView.config = new BarkoderConfig(context, licenseKey, licenseCheckResult -> {
      BarkoderLog.i(TAG, "License Info: " + Barkoder.GetLicenseInfo());
    });
  }

  private void registerWithLicenseKey(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String licenseKey = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      this.licenseKey = licenseKey;
    });

    callbackContext.success("licenseKey: " + licenseKey);
  }

  @Override
  public void scanningFinished(Barkoder.Result[] results, Bitmap[] thumbnails, Bitmap image) {
    JSONObject barkoderResultsToJSON = BarkoderUtil.barkoderResultsToJSON(results, thumbnails, image);
    PluginResult result = new PluginResult(PluginResult.Status.OK, barkoderResultsToJSON);
    if (!barkoderView.config.isCloseSessionOnResultEnabled()) {
      result.setKeepCallback(true);
    }
    resultCallbackContext.sendPluginResult(result);
  }

  // - Setters

  private void setZoomFactor(JSONArray args, CallbackContext callbackContext) throws JSONException {
    double zoomFactor = args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.setZoomFactor((float) zoomFactor);
    });

    callbackContext.success();
  }

  private void setFlashEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.setFlashEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setPreviewMirrored(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.setPreviewMirrored(enabled);
    });

    callbackContext.success();
  }

  private void startCamera(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.startCamera();
    });

    callbackContext.success();
  }

  private void startScanning(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.startScanning(this);
    });
  }

  private void stopScanning(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.stopScanning();
    });

    callbackContext.success();
  }

  private void pauseScanning(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.pauseScanning();
    });

    callbackContext.success();
  }

  private void freezeScanning(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.freezeScanning();
    });

    callbackContext.success();
  }

  private void unfreezeScanning(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.unfreezeScanning();
    });

    callbackContext.success();
  }

  private void captureImage(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.captureImage();
    });

    callbackContext.success();
  }

  private void scanImage(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String base64image = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      // Decode the base64 image string into a byte array using android.util.Base64
      byte[] imageData = android.util.Base64.decode(base64image, android.util.Base64.DEFAULT);
      if (imageData == null) {
        return; // If decoding fails, exit
      }

      // Create a Bitmap from the decoded byte array
      Bitmap image = BitmapFactory.decodeByteArray(imageData, 0, imageData.length);
      if (image == null) {
        return;
      }

      // This image's own result callback, so camera scanning (startScanning) keeps its callback
      // and the image result goes only to this scanImage call
      BarkoderHelper.scanImage(image, barkoderView.config, (results, thumbnails, resultImage) -> {
        JSONObject barkoderResultsToJSON = BarkoderUtil.barkoderResultsToJSON(results, thumbnails, resultImage);
        callbackContext.success(barkoderResultsToJSON);
      }, this.barkoderView.getContext());
    });
  }

  private void setLocationLineColor(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hexColor = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setLocationLineColor(BarkoderUtil.hexColorToIntColor(hexColor));
    });

    callbackContext.success();
  }

  private void setLocationLineWidth(JSONArray args, CallbackContext callbackContext) throws JSONException {
    double lineWidth = args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setLocationLineWidth((float) lineWidth);
    });

    callbackContext.success();
  }

  private void setRoiLineColor(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hexColor = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setRoiLineColor(BarkoderUtil.hexColorToIntColor(hexColor));
    });

    callbackContext.success();
  }

  private void setRoiLineWidth(JSONArray args, CallbackContext callbackContext) throws JSONException {
    double lineWidth = args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setRoiLineWidth((float) lineWidth);
    });

    callbackContext.success();
  }

  private void setRoiOverlayBackgroundColor(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hexColor = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setRoiOverlayBackgroundColor(BarkoderUtil.hexColorToIntColor(hexColor));
    });

    callbackContext.success();
  }

  private void setCloseSessionOnResultEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setCloseSessionOnResultEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setImageResultEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setImageResultEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setLocationInImageResultEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setLocationInImageResultEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setRegionOfInterest(JSONArray args, CallbackContext callbackContext) throws JSONException {
    double left = args.getDouble(0);
    double top = args.getDouble(1);
    double width = args.getDouble(2);
    double height = args.getDouble(3);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        barkoderView.config.setRegionOfInterest((float) left, (float) top, (float) width, (float) height);

        callbackContext.success();
      } catch (IllegalArgumentException ex) {
        callbackContext.error(BarkoderErrors.ROI_NOT_SET + "Error: " + ex.getMessage());
      }
    });
  }

  private void setThreadsLimit(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int threadsLimit = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        BarkoderConfig.SetThreadsLimit(threadsLimit);

        callbackContext.success();
      } catch (IllegalArgumentException ex) {
        callbackContext.error(BarkoderErrors.THREADS_LIMIT_NOT_SET + "Error: " + ex.getMessage());
      }
    });
  }

  private void setLocationInPreviewEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setLocationInPreviewEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setPinchToZoomEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setPinchToZoomEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setRegionOfInterestVisible(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean regionOfInterestVisible = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setRegionOfInterestVisible(regionOfInterestVisible);
    });

    callbackContext.success();
  }

  private void setBarkoderResolution(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int resolutionIndex = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        BarkoderResolution bkdResolution = BarkoderResolution.values()[resolutionIndex];
        barkoderView.config.setBarkoderResolution(bkdResolution);

        callbackContext.success();
      } catch (IllegalArgumentException ex) {
        callbackContext.error(BarkoderErrors.INVALID_RESOLUTION + "Error: " + ex.getMessage());
      }
    });
  }

  private void setRoiCenterMark(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int roiCenterMarkIndex = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
        BarkoderRoiCenterMark roiCenterMark = BarkoderRoiCenterMark.values()[roiCenterMarkIndex];
        barkoderView.config.setRoiCenterMark(roiCenterMark);

        callbackContext.success();
    });
  }

  private void setBeepOnSuccessEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setBeepOnSuccessEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setVibrateOnSuccessEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setVibrateOnSuccessEnabled(enabled);
    });

    callbackContext.success();
  }

  private void showLogMessages(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean show = args.getBoolean(0);

    // TODO: - Logic about log messages
//    this.cordova.getActivity().runOnUiThread(() -> { ; });

    callbackContext.success();
  }

  private void setBarcodeTypeLengthRange(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int barcodeTypeOrdinal = args.getInt(0);
    int min = args.getInt(1);
    int max = args.getInt(2);

    this.cordova.getActivity().runOnUiThread(() -> {
      if (barcodeTypeOrdinal == Barkoder.BarcodeType.Code128.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Code93.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Code39.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Codabar.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Code11.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Msi.ordinal() ||
              barcodeTypeOrdinal == Barkoder.DecoderType.Pharmacode.getValue() ||
              barcodeTypeOrdinal == Barkoder.DecoderType.PharmacodeTwoTrack.getValue()) {
        try {
          final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                  barkoderView.config.getDecoderConfig());

          if (specificConfig != null) {
            if (specificConfig.setLengthRange(min, max) == 0)
              callbackContext.success();
            else
              callbackContext.error(BarkoderErrors.LENGTH_RANGE_NOT_VALID + "");
          } else {
            callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "");
          }
        } catch (Exception ex) {
          callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
        }
      } else {
        callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_SUPPORTED + "");
      }
    });
  }

  private void setEncodingCharacterSet(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String characterSet = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().encodingCharacterSet = characterSet;
    });

    callbackContext.success();
  }

  private void setDecodingSpeed(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int decodingSpeedOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().decodingSpeed = Barkoder.DecodingSpeed.valueOf(decodingSpeedOrdinal);
    });

    callbackContext.success();
  }

  private void setFormattingType(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int formattingTypeOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().formattingType = Barkoder.FormattingType.valueOf(formattingTypeOrdinal);
    });

    callbackContext.success();
  }

  private void setCode11ChecksumType(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int checksumTypeOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        barkoderView.config.getDecoderConfig().Code11.checksumType = Barkoder.Code11ChecksumType.valueOf(checksumTypeOrdinal);

        callbackContext.success();
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.CHECKSUM_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
      }
    });
  }

  private void setMsiChecksumType(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int checksumTypeOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        barkoderView.config.getDecoderConfig().Msi.checksumType = Barkoder.MsiChecksumType.valueOf(checksumTypeOrdinal);

        callbackContext.success();
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.CHECKSUM_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
      }
    });
  }

  private void setCode39ChecksumType(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int checksumTypeOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        barkoderView.config.getDecoderConfig().Code39.checksumType = Barkoder.Code39ChecksumType.valueOf(checksumTypeOrdinal);

        callbackContext.success();
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.CHECKSUM_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
      }
    });
  }

  private void setBarcodeTypeEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int barcodeTypeOrdinal = args.getInt(0);
    boolean enabled = args.getBoolean(1);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                barkoderView.config.getDecoderConfig());

        if (specificConfig != null) {
          specificConfig.enabled = enabled;

          callbackContext.success();
        } else {
          callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "");
        }
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
      }
    });
  }

  private void setMulticodeCachingEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean multicodeCachingEnabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      BarkoderConfig.SetMulticodeCachingEnabled(multicodeCachingEnabled);
    });

    callbackContext.success();
  }

  private void setMulticodeCachingDuration(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int multicodeCachingDuration = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      BarkoderConfig.SetMulticodeCachingDuration(multicodeCachingDuration);
    });

    callbackContext.success();
  }

  private void setMaximumResultsCount(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int maximumResultsCount = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().maximumResultsCount = maximumResultsCount;
    });

    callbackContext.success();
  }

  private void setBarcodeThumbnailOnResultEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setThumbnailOnResultEnabled(enabled);
    });

    callbackContext.success();
  }

  private void setThresholdBetweenDuplicatesScans(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int thresholdBetweenDuplicatesScans = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setThresholdBetweenDuplicatesScans(thresholdBetweenDuplicatesScans);
    });

    callbackContext.success();
  }

  private void setResultConfirmationCount(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int resultConfirmationCount = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setResultConfirmationCount(resultConfirmationCount);
    });

    callbackContext.success();
  }

  private void setResultConfirmationTimeoutMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int resultConfirmationTimeoutMs = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setResultConfirmationTimeoutMs(resultConfirmationTimeoutMs);
    });

    callbackContext.success();
  }

  private void setResultConfirmationMinDurationMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int resultConfirmationMinDurationMs = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setResultConfirmationMinDurationMs(resultConfirmationMinDurationMs);
    });

    callbackContext.success();
  }

  private void setUpcEanDeblurEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().upcEanDeblur = enabled;
    });

    callbackContext.success();
  }

  private void setMisshaped1DEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().enableMisshaped1D = enabled;
    });

    callbackContext.success();
  }

  private void setEnableVINRestrictions(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enableVINRestrictions = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().enableVINRestrictions = enableVINRestrictions;
    });

    callbackContext.success();
  }

  private void setDatamatrixDpmModeEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().Datamatrix.dpmMode = enabled);

    callbackContext.success();
  }

  private void setQrDpmModeEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().QR.dpmMode = enabled);

    callbackContext.success();
  }

  private void setQrMicroDpmModeEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().QRMicro.dpmMode = enabled);

    callbackContext.success();
  }

  private void setQrMultiPartMergeEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().QR.multiPartMerge = enabled);

    callbackContext.success();
  }

  private void configureBarkoder(JSONArray args, CallbackContext callbackContext) throws JSONException {
    JSONObject configAsJson = args.getJSONObject(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        // Its easier for the users to send us hex color from the cross platform
        if (configAsJson.has("roiLineColor")) {
          String colorAsHex = configAsJson.getString("roiLineColor");
          configAsJson.put("roiLineColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        if (configAsJson.has("roiOverlayBackgroundColor")) {
          String colorAsHex = configAsJson.getString("roiOverlayBackgroundColor");
          configAsJson.put("roiOverlayBackgroundColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        if (configAsJson.has("locationLineColor")) {
          String colorAsHex = configAsJson.getString("locationLineColor");
          configAsJson.put("locationLineColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        if (configAsJson.has("scanningIndicatorColor")) {
          String colorAsHex = configAsJson.getString("scanningIndicatorColor");
          configAsJson.put("scanningIndicatorColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        if (configAsJson.has("selectedLocationColor")) {
          String colorAsHex = configAsJson.getString("selectedLocationColor");
          configAsJson.put("selectedLocationColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        if (configAsJson.has("nonSelectedLocationColor")) {
          String colorAsHex = configAsJson.getString("nonSelectedLocationColor");
          configAsJson.put("nonSelectedLocationColor", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        if (configAsJson.has("headerTextColorSelected")) {
          String colorAsHex = configAsJson.getString("headerTextColorSelected");
          configAsJson.put("headerTextColorSelected", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        if (configAsJson.has("headerTextColorNonSelected")) {
          String colorAsHex = configAsJson.getString("headerTextColorNonSelected");
          configAsJson.put("headerTextColorNonSelected", BarkoderUtil.hexColorToIntColor(colorAsHex));
        }

        String[] keys = {
            "aztec", "aztecCompact", "qr", "qrMicro", "code128", "code93", "code39",
            "codabar", "code11", "msi", "upcA", "upcE", "upcE1", "ean13", "ean8",
            "pdf417", "pdf417Micro", "datamatrix", "code25", "interleaved25", "itf14",
            "iata25", "matrix25", "datalogic25", "coop25", "code32", "telepen", "dotcode",
            "idDocument", "databar14", "databarLimited", "databarExpanded",
            "postalIMB", "postnet", "planet", "australianPost", "royalMail", "kix", "japanesePost", "maxiCode", "ocrText",
            "rmqr", "pharmacode", "pharmacodeTwoTrack", "upu4State", "canadaPost", "hanXin", "mailmark", "cepnet",
            "minLength", "maxLength", "threadsLimit", "roiX", "roiY", "roiWidth", "roiHeight"
        };

        String[] values = {
            "Aztec", "Aztec Compact", "QR", "QR Micro", "Code 128", "Code 93", "Code 39",
            "Codabar", "Code 11", "MSI", "Upc-A", "Upc-E", "Upc-E1", "Ean-13", "Ean-8",
            "PDF 417", "PDF 417 Micro", "Datamatrix", "Code 25", "Interleaved 2 of 5", "ITF 14",
            "IATA 25", "Matrix 25", "Datalogic 25", "COOP 25", "Code 32", "Telepen", "Dotcode",
            "ID Document", "Databar 14", "Databar Limited", "Databar Expanded",
            "Postal IMB", "Postnet", "Planet", "Australian Post", "Royal Mail", "KIX", "Japanese Post", "MaxiCode", "OCR Text",
            "rMQR", "Pharmacode", "Pharmacode Two-Track", "UPU 4-State", "Canada Post", "Han Xin", "Mailmark", "CEPNet",
            "minimumLength", "maximumLength", "maxThreads", "roi_x", "roi_y", "roi_w", "roi_h"
        };

        Map<String, String> map = new HashMap<>();
        for (int i = 0; i < keys.length; i++) {
          map.put(keys[i], values[i]);
        }

        JSONObject convertedConfigAsJson = renameConfigKeys(configAsJson, map);

        BarkoderHelper.applyJsonToConfig(barkoderView.config, convertedConfigAsJson);

        callbackContext.success();
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.BARKODER_CONFIG_IS_NOT_VALID + "Error: " + ex.getMessage());
      }
    });
  }

  // Renames the keys that equal a key of the map, at every level. A substring is never replaced ("qr" leaves
  // "qrMicro" alone) and values are never touched, so a matchFilter or header text format stays as it was given
  private static JSONObject renameConfigKeys(JSONObject source, Map<String, String> sdkKeys) throws JSONException {
    JSONObject renamed = new JSONObject();
    Iterator<String> keys = source.keys();
    while (keys.hasNext()) {
      String key = keys.next();
      Object value = source.get(key);
      String sdkKey = sdkKeys.get(key);
      renamed.put(sdkKey != null ? sdkKey : key,
          value instanceof JSONObject ? renameConfigKeys((JSONObject) value, sdkKeys) : value);
    }
    return renamed;
  }

  private void setIdDocumentMasterChecksumEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().IDDocument.masterChecksumType = Barkoder.StandardChecksumType.valueOf(enabled ? 1 : 0));

    callbackContext.success();
  }

  private void setUPCEexpandToUPCA(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().UpcE.expandToUPCA = value);

    callbackContext.success();
  }

  private void setUPCE1expandToUPCA(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.getDecoderConfig().UpcE1.expandToUPCA = value);

    callbackContext.success();
  }

  private void setCustomOption(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String option = args.getString(0);
    int value = args.getInt(1);

    this.cordova.getActivity().runOnUiThread(() -> {
      Barkoder.SetCustomOption(barkoderView.config.getDecoderConfig(), option, value);
    });
  }

  private void setCustomOptionGlobal(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String option = args.getString(0);
    int value = args.getInt(1);

    this.cordova.getActivity().runOnUiThread(() -> {
      Barkoder.SetCustomOptionGlobal(option, value);
    });
  }

  private void setScanningIndicatorColor(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hexColor = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setScanningIndicatorColor(BarkoderUtil.hexColorToIntColor(hexColor));
    });

    callbackContext.success();
  }

  private void setScanningIndicatorWidth(JSONArray args, CallbackContext callbackContext) throws JSONException {
    double lineWidth = args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setScanningIndicatorWidth((float) lineWidth);
    });

    callbackContext.success();
  }

  private void setScanningIndicatorAnimation(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int animation = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setScanningIndicatorAnimation(animation);
    });

    callbackContext.success();
  }

  private void setScanningIndicatorAlwaysVisible(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.config.setScanningIndicatorAlwaysVisible(value));

    callbackContext.success();
  }

  private void setDynamicExposure(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int dynamicExposure = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.setDynamicExposure(dynamicExposure);
    });

    callbackContext.success();
  }

  private void setExposureCompensationSequence(JSONArray args, CallbackContext callbackContext) throws JSONException {
    JSONArray valuesAsJson = args.getJSONArray(0);
    float[] values = new float[valuesAsJson.length()];

    for (int i = 0; i < valuesAsJson.length(); i++) {
      values[i] = (float) valuesAsJson.getDouble(i);
    }

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.setExposureCompensationSequence(values);
    });

    callbackContext.success();
  }

  private void setCentricFocusAndExposure(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.setCentricFocusAndExposure(value));

    callbackContext.success();
  }

  private void setEnableComposite(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().enableComposite = value;
    });

    callbackContext.success();
  }

  private void setVideoStabilization(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> barkoderView.setVideoStabilization(value));

    callbackContext.success();
  }

  private void setCamera(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int index = args.getInt(0);

    if (index < 0 || index >= BarkoderCameraPosition.values().length) {
      callbackContext.error(BarkoderErrors.INVALID_CAMERA_POSITION + BarkoderErrors.INVALID_CAMERA_POSITION.getErrorMessage());
      return;
    }

    this.cordova.getActivity().runOnUiThread(() -> {
      BarkoderCameraPosition bkdCameraPosition = BarkoderCameraPosition.values()[index];
      barkoderView.setCamera(bkdCameraPosition);

      callbackContext.success();
    });
  }

  private void setShowDuplicatesLocations(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setShowDuplicatesLocations(value);
      callbackContext.success();
    });
  }

  private void setARMode(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int index = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setARModeEnabled(BarkoderARMode.values()[index]);
      callbackContext.success();
    });
  }

  private void setARResultDisappearanceDelayMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int delay = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setResultDisappearanceDelayMs(delay);
      callbackContext.success();
    });
  }

  private void setARLocationTransitionSpeed(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float speed = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setLocationTransitionSpeed(speed);
      callbackContext.success();
    });
  }

  private void setAROverlayRefresh(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int index = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setOverlayRefresh(BarkoderAROverlayRefresh.values()[index]);
      callbackContext.success();
    });
  }

  private void setARSelectedLocationColor(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hexColor = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setSelectedLocationColor(BarkoderUtil.hexColorToIntColor(hexColor));
      callbackContext.success();
    });
  }

  private void setARNonSelectedLocationColor(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hexColor = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setNonSelectedLocationColor(BarkoderUtil.hexColorToIntColor(hexColor));
      callbackContext.success();
    });
  }

  private void setARSelectedLocationLineWidth(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float width = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setSelectedLocationLineWidth(width);
      callbackContext.success();
    });
  }

  private void setARNonSelectedLocationLineWidth(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float width = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setNonSelectedLocationLineWidth(width);
      callbackContext.success();
    });
  }

  private void setARLocationType(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int index = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setLocationType(BarkoderARLocationType.values()[index]);
      callbackContext.success();
    });
  }

  private void setARDoubleTapToFreezeEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setDoubleTapToFreezeEnabled(enabled);
      callbackContext.success();
    });
  }

  private void setARImageResultEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setImageResultEnabled(enabled);
      callbackContext.success();
    });
  }

  private void setARBarcodeThumbnailOnResultEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean enabled = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setBarcodeThumbnailOnResultEnabled(enabled);
      callbackContext.success();
    });
  }

  private void setARResultLimit(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int limit = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setResultLimit(limit);
      callbackContext.success();
    });
  }

  private void setARContinueScanningOnLimit(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setContinueScanningOnLimit(value);
      callbackContext.success();
    });
  }

  private void setAREmitResultsAtSessionEndOnly(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setEmitResultsAtSessionEndOnly(value);
      callbackContext.success();
    });
  }

  private void setARHeaderHeight(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderHeight(value);
      callbackContext.success();
    });
  }

  private void setARHeaderShowMode(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int index = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderShowMode(BarkoderARHeaderShowMode.values()[index]);
      callbackContext.success();
    });
  }

  private void setARHeaderMaxTextHeight(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderMaxTextHeight(value);
      callbackContext.success();
    });
  }

  private void setARHeaderMinTextHeight(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderMinTextHeight(value);
      callbackContext.success();
    });
  }

  private void setARHeaderTextColorSelected(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hex = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderTextColorSelected(BarkoderUtil.hexColorToIntColor(hex));
      callbackContext.success();
    });
  }

  private void setARHeaderTextColorNonSelected(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String hex = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderTextColorNonSelected(BarkoderUtil.hexColorToIntColor(hex));
      callbackContext.success();
    });
  }

  private void setARHeaderHorizontalTextMargin(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderHorizontalTextMargin(value);
      callbackContext.success();
    });
  }

  private void setARHeaderVerticalTextMargin(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderVerticalTextMargin(value);
      callbackContext.success();
    });
  }

  private void setARHeaderTextFormat(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String format = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHeaderTextFormat(format);
      callbackContext.success();
    });
  }

  private void setARReturnOnlyMatchedResults(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setReturnOnlyMatchedResults(value);
      callbackContext.success();
    });
  }

  private void setARDisplayOnlyMatchedResults(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setDisplayOnlyMatchedResults(value);
      callbackContext.success();
    });
  }

  private void configureCloseButton(JSONArray args, CallbackContext callbackContext) throws JSONException {
    final boolean visible = args.getBoolean(0);
    final float positionX = (float) args.getDouble(1);
    final float positionY = (float) args.getDouble(2);
    final Float iconSize = args.isNull(3) ? null : (float) args.getDouble(3);
    final String tintHex = args.isNull(4) ? null : args.getString(4);
    final Integer tintColor = BarkoderUtil.hexColorToIntColorOrNull(tintHex);
    final String bgHex = args.isNull(5) ? null : args.getString(5);
    final Integer backgroundColor = BarkoderUtil.hexColorToIntColorOrNull(bgHex);
    final Float cornerRadius = args.isNull(6) ? null : (float) args.getDouble(6);
    final Float padding = args.isNull(7) ? null : (float) args.getDouble(7);
    final Boolean useCustomIcon = args.isNull(8) ? null : args.getBoolean(8);
    final String base64CustomIcon = args.isNull(9) ? null : args.getString(9);
    final Bitmap customIcon = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIcon);

    this.cordova.getActivity().runOnUiThread(() -> {
        barkoderView.configureCloseButton(
          visible,
          new float[] { positionX, positionY },
          iconSize,
          tintColor,
          backgroundColor,
          cornerRadius,
          padding,
          useCustomIcon,
          customIcon,
          () -> cordova.getActivity().runOnUiThread(() -> {
            webView.loadUrl("javascript:cordova.fireDocumentEvent('barkoderCloseButtonTappedEvent')");
          })
        );
        callbackContext.success();
    });
  }

  private void configureFlashButton(JSONArray args, CallbackContext callbackContext) throws JSONException {
    final boolean visible = args.getBoolean(0);
    final float positionX = (float) args.getDouble(1);
    final float positionY = (float) args.getDouble(2);
    final Float iconSize = args.isNull(3) ? null : (float) args.getDouble(3);
    final String tintHex = args.isNull(4) ? null : args.getString(4);
    final Integer tintColor = BarkoderUtil.hexColorToIntColorOrNull(tintHex);
    final String bgHex = args.isNull(5) ? null : args.getString(5);
    final Integer backgroundColor = BarkoderUtil.hexColorToIntColorOrNull(bgHex);
    final Float cornerRadius = args.isNull(6) ? null : (float) args.getDouble(6);
    final Float padding = args.isNull(7) ? null : (float) args.getDouble(7);
    final Boolean useCustomIcon = args.isNull(8) ? null : args.getBoolean(8);
    final String base64CustomIconFlashOn = args.isNull(9) ? null : args.getString(9);
    final String base64CustomIconFlashOff = args.isNull(10) ? null : args.getString(10);

    final Bitmap customIconFlashOn = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconFlashOn);
    final Bitmap customIconFlashOff = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconFlashOff);

    this.cordova.getActivity().runOnUiThread(() -> {
        barkoderView.configureFlashButton(
          visible,
          new float[] { positionX, positionY },
          iconSize,
          tintColor,
          backgroundColor,
          cornerRadius,
          padding,
          useCustomIcon,
          customIconFlashOn,
          customIconFlashOff
        );
        callbackContext.success();
    });
  }

  private void configureZoomButton(JSONArray args, CallbackContext callbackContext) throws JSONException {
    final boolean visible = args.getBoolean(0);
    final float positionX = (float) args.getDouble(1);
    final float positionY = (float) args.getDouble(2);
    final Float iconSize = args.isNull(3) ? null : (float) args.getDouble(3);
    final String tintHex = args.isNull(4) ? null : args.getString(4);
    final Integer tintColor = BarkoderUtil.hexColorToIntColorOrNull(tintHex);
    final String bgHex = args.isNull(5) ? null : args.getString(5);
    final Integer backgroundColor = BarkoderUtil.hexColorToIntColorOrNull(bgHex);
    final Float cornerRadius = args.isNull(6) ? null : (float) args.getDouble(6);
    final Float padding = args.isNull(7) ? null : (float) args.getDouble(7);
    final Boolean useCustomIcon = args.isNull(8) ? null : args.getBoolean(8);
    final String base64CustomIconZoomedIn = args.isNull(9) ? null : args.getString(9);
    final String base64CustomIconZoomedOut = args.isNull(10) ? null : args.getString(10);

    final Bitmap customIconZoomedIn = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconZoomedIn);
    final Bitmap customIconZoomedOut = BarkoderUtil.decodeBase64BitmapOrNull(base64CustomIconZoomedOut);

    final Float zoomedInFactor = args.isNull(11) ? null : (float) args.getDouble(11);
    final Float zoomedOutFactor = args.isNull(12) ? null : (float) args.getDouble(12);

    this.cordova.getActivity().runOnUiThread(() -> {
        barkoderView.configureZoomButton(
          visible,
          new float[] { positionX, positionY },
          iconSize,
          tintColor,
          backgroundColor,
          cornerRadius,
          padding,
          useCustomIcon,
          customIconZoomedIn,
          customIconZoomedOut,
          zoomedInFactor,
          zoomedOutFactor
        );
        callbackContext.success();
    });
  }

  private void selectVisibleBarcodes(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.selectVisibleBarcodes();
    });

    callbackContext.success();
  }

  private void resetARCache(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.resetArCache();
    });

    callbackContext.success();
  }

  private void setPowerSavingMode(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int powerSavingMode = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setPowerSavingMode(powerSavingMode);
    });

    callbackContext.success();
  }

  // Getters

  private void isFlashAvailable(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.isFlashAvailable(value -> callbackContext.success(String.valueOf(value)));
    });
  }

  private void isPreviewMirrored(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.isPreviewMirrored()));
    });
  }

  private void isCloseSessionOnResultEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isCloseSessionOnResultEnabled()));
    });
  }

  private void isImageResultEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isImageResultEnabled()));
    });
  }

  private void isLocationInImageResultEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isLocationInImageResultEnabled()));
    });
  }

  private void isLocationInPreviewEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isLocationInPreviewEnabled()));
    });
  }

  private void isPinchToZoomEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isPinchToZoomEnabled()));
    });
  }

  private void isRegionOfInterestVisible(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isRegionOfInterestVisible()));
    });
  }

  private void isBeepOnSuccessEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isBeepOnSuccessEnabled()));
    });
  }

  private void isVibrateOnSuccessEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isVibrateOnSuccessEnabled()));
    });
  }

  private void getVersion(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(Barkoder.GetVersion());
    });
  }

  private void getLibVersion(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(Barkoder.GetLibVersion());
    });
  }

  private void getLocationLineColorHex(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hexColor = String.format("#%08X", barkoderView.config.getLocationLineColor());
      callbackContext.success(hexColor);
    });
  }

  private void getRoiLineColorHex(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hexColor = String.format("#%08X", barkoderView.config.getRoiLineColor());
      callbackContext.success(hexColor);
    });
  }

  private void getRoiOverlayBackgroundColorHex(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hexColor = String.format("#%08X", barkoderView.config.getRoiOverlayBackgroundColor());
      callbackContext.success(hexColor);
    });
  }

  private void getMaxZoomFactor(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.getMaxZoomFactor(value -> callbackContext.success(String.valueOf(value)));
    });
  }

  private void getCurrentZoomFactor(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.getCurrentZoomFactor()));
    });
  }

  private void getLocationLineWidth(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getLocationLineWidth()));
    });
  }

  private void getRoiLineWidth(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getRoiLineWidth()));
    });
  }

  private void getRegionOfInterest(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      Barkoder.BKRect roiRect = barkoderView.config.getRegionOfInterest();
      JSONObject jsonObject = new JSONObject();
      try {
        jsonObject.put("roiX", roiRect.left);
        jsonObject.put("roiY", roiRect.top);
        jsonObject.put("roiWidth", roiRect.width);
        jsonObject.put("roiHeight", roiRect.height);
        callbackContext.success(jsonObject);
      } catch (JSONException e) {
        callbackContext.error(e.getMessage());
      }
    });
  }

  private void getBarcodeTypeLengthRange(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int barcodeTypeOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      if (barcodeTypeOrdinal == Barkoder.BarcodeType.Code128.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Code93.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Code39.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Codabar.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Code11.ordinal() ||
              barcodeTypeOrdinal == Barkoder.BarcodeType.Msi.ordinal() ||
              barcodeTypeOrdinal == Barkoder.DecoderType.Pharmacode.getValue() ||
              barcodeTypeOrdinal == Barkoder.DecoderType.PharmacodeTwoTrack.getValue()) {

        try {
          final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                  barkoderView.config.getDecoderConfig());

          if (specificConfig != null) {
            JSONObject jsonObject = new JSONObject();
            jsonObject.put(specificConfig.typeName, Arrays.asList(specificConfig.minimumLength, specificConfig.maximumLength));
            callbackContext.success(jsonObject);
          } else {
            callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "");
          }
        } catch (Exception ex) {
          callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
        }
      } else {
        callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_SUPPORTED + "");
      }
    });
  }

  private void getMsiChecksumType(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Msi.checksumType.ordinal());
    });
  }

  private void getCode39ChecksumType(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Code39.checksumType.ordinal());
    });
  }

  private void getCode11ChecksumType(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Code11.checksumType.ordinal());
    });
  }

  private void getEncodingCharacterSet(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().encodingCharacterSet);
    });
  }

  private void getDecodingSpeed(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().decodingSpeed.ordinal());
    });
  }

  private void getFormattingType(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().formattingType.ordinal());
    });
  }

  private void getThreadsLimit(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(BarkoderConfig.GetThreadsLimit());
    });
  }

  private void getMaximumResultsCount(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().maximumResultsCount);
    });
  }

  private void isBarcodeTypeEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int barcodeTypeOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                barkoderView.config.getDecoderConfig());

        if (specificConfig != null) {
          JSONObject jsonObject = new JSONObject();
          jsonObject.put(specificConfig.typeName, specificConfig.enabled);
          callbackContext.success(jsonObject);
        } else {
          callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "");
        }
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
      }
    });
  }

  private void getMulticodeCachingEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(BarkoderConfig.IsMulticodeCachingEnabled()));
    });
  }

  private void getMulticodeCachingDuration(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(BarkoderConfig.GetMulticodeCachingDuration());
    });
  }

  private void isUpcEanDeblurEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().upcEanDeblur));
    });
  }

  private void isMisshaped1DEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().enableMisshaped1D));
    });
  }

  private void isBarcodeThumbnailOnResultEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getThumbnailOnResulEnabled()));
    });
  }

  private void getThresholdBetweenDuplicatesScans(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getThresholdBetweenDuplicatesScans());
    });
  }

  private void getResultConfirmationCount(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getResultConfirmationCount());
    });
  }

  private void getResultConfirmationTimeoutMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getResultConfirmationTimeoutMs());
    });
  }

  private void getResultConfirmationMinDurationMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getResultConfirmationMinDurationMs());
    });
  }

  private void isVINRestrictionsEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().enableVINRestrictions));
    });
  }

  private void getBarkoderResolution(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getBarkoderResolution().ordinal());
    });
  }

  private void getRoiCenterMark(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getRoiCenterMark().ordinal());
    });
  }

  private void isDatamatrixDpmModeEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().Datamatrix.dpmMode));
    });
  }

  private void isQrDpmModeEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().QR.dpmMode));
    });
  }

  private void isQrMicroDpmModeEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().QRMicro.dpmMode));
    });
  }

  private void isQrMultiPartMergeEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().QR.multiPartMerge));
    });
  }

  private void isIdDocumentMasterChecksumEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().IDDocument.masterChecksumType.ordinal() == 1));
    });
  }

  private void getScanningIndicatorColorHex(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hexColor = String.format("#%08X", barkoderView.config.getScanningIndicatorColor());
      callbackContext.success(hexColor);
    });
  }

  private void getScanningIndicatorWidth(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getScanningIndicatorWidth()));
    });
  }

  private void getScanningIndicatorAnimation(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getScanningIndicatorAnimation()));
    });
  }

  private void isScanningIndicatorAlwaysVisible(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isScanningIndicatorAlwaysVisible()));
    });
  }

  private void getShowDuplicatesLocations(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getShowDuplicatesLocations()));
    });
  }

  private void getARMode(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().getARMode().ordinal());
    });
  }

  private void getARResultDisappearanceDelayMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().getResultDisappearanceDelayMs());
    });
  }

  private void getARLocationTransitionSpeed(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getLocationTransitionSpeed()));
    });
  }

  private void getAROverlayRefresh(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().getOverlayRefresh().ordinal());
    });
  }

  private void getARSelectedLocationColor(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hex = String.format("#%08X", barkoderView.config.getArConfig().getSelectedLocationColor());
      callbackContext.success(hex);
    });
  }

  private void getARNonSelectedLocationColor(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hex = String.format("#%08X", barkoderView.config.getArConfig().getNonSelectedLocationColor());
      callbackContext.success(hex);
    });
  }

  private void getARSelectedLocationLineWidth(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getSelectedLocationLineWidth()));
    });
  }

  private void getARNonSelectedLocationLineWidth(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getNonSelectedLocationLineWidth()));
    });
  }

  private void getARLocationType(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().getLocationType().ordinal());
    });
  }

  private void isARDoubleTapToFreezeEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().isDoubleTapToFreezeEnabled()));
    });
  }

  private void isARImageResultEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().isImageResultEnabled()));
    });
  }

  private void isARBarcodeThumbnailOnResultEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().isBarcodeThumbnailOnResultEnabled()));
    });
  }

  private void getARResultLimit(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().getResultLimit());
    });
  }

  private void getARContinueScanningOnLimit(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getContinueScanningOnLimit()));
    });
  }

  private void getAREmitResultsAtSessionEndOnly(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getEmitResultsAtSessionEndOnly()));
    });
  }

  private void getARHeaderHeight(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getHeaderHeight()));
    });
  }

  private void getARHeaderShowMode(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().getHeaderShowMode().ordinal());
    });
  }

  private void getARHeaderMaxTextHeight(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getHeaderMaxTextHeight()));
    });
  }

  private void getARHeaderMinTextHeight(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getHeaderMinTextHeight()));
    });
  }

  private void getARHeaderTextColorSelected(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hex = String.format("#%08X", barkoderView.config.getArConfig().getHeaderTextColorSelected());
      callbackContext.success(hex);
    });
  }

  private void getARHeaderTextColorNonSelected(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String hex = String.format("#%08X", barkoderView.config.getArConfig().getHeaderTextColorNonSelected());
      callbackContext.success(hex);
    });
  }

  private void getARHeaderHorizontalTextMargin(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getHeaderHorizontalTextMargin()));
    });
  }

  private void getARHeaderVerticalTextMargin(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getHeaderVerticalTextMargin()));
    });
  }

  private void getARHeaderTextFormat(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().getHeaderTextFormat());
    });
  }

  private void getARReturnOnlyMatchedResults(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getReturnOnlyMatchedResults()));
    });
  }

  private void getARDisplayOnlyMatchedResults(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getDisplayOnlyMatchedResults()));
    });
  }

  private void getPowerSavingMode(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getPowerSavingMode()));
    });
  }

  private void getDeviceId(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(Barkoder.GetDeviceId());
    });
  }

  private void setMatchFilter(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String value = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().matchFilter = value;
    });

    callbackContext.success();
  }

  private void getMatchFilter(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().matchFilter);
    });
  }

  private void setReturnOnlyMatchedResults(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().returnOnlyMatchedResults = value;
    });

    callbackContext.success();
  }

  private void getReturnOnlyMatchedResults(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getDecoderConfig().returnOnlyMatchedResults));
    });
  }

  public int getScaledPixels(float pixels) {
    // Get the screen's density scale
    final float scale = this.cordova.getActivity().getResources().getDisplayMetrics().density;
    // Convert the dps to pixels, based on density scale
    return (int) (pixels * scale + 0.5f);
  }

  private void setLocationCornerRadius(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.locationCornerRadius = value;
      callbackContext.success();
    });
  }

  private void setShowFrameCandidates(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.showFrameCandidates(value);
      callbackContext.success();
    });
  }

  private void setAutoBoostEnabled(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      BarkoderConfig.SetAutoBoostEnabled(value);
      callbackContext.success();
    });
  }

  private void setResultConfirmationResetOnNewBarcodeMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.setResultConfirmationResetOnNewBarcodeMs(value);
      callbackContext.success();
    });
  }

  private void setScanLayout(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String value = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().scanLayout = value;
      callbackContext.success();
    });
  }

  private void setARUseGyroscope(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setUseGyroscope(value);
      callbackContext.success();
    });
  }

  private void setARHideOutsideScanArea(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setHideOutsideScanArea(value);
      callbackContext.success();
    });
  }

  private void setARCornerRadius(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().cornerRadius = value;
      callbackContext.success();
    });
  }

  private void setARScanLayoutAutoAccept(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setScanLayoutAutoAccept(value);
      callbackContext.success();
    });
  }

  private void setARScanLayoutTextInside(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setScanLayoutTextInside(value);
      callbackContext.success();
    });
  }

  private void setARLocationTransitionAcceleration(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setLocationTransitionAcceleration(value);
      callbackContext.success();
    });
  }

  private void setARLocationTransitionDeceleration(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().setLocationTransitionDeceleration(value);
      callbackContext.success();
    });
  }

  private void setARAppearDurationMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().appearDurationMs = value;
      callbackContext.success();
    });
  }

  private void setARAppearStartPercent(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().appearStartPercent = value;
      callbackContext.success();
    });
  }

  private void setARAppearCurve(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().appearCurve = value;
      callbackContext.success();
    });
  }

  private void setARRevealMaxSpeedPercent(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().revealMaxSpeedPercent = value;
      callbackContext.success();
    });
  }

  private void setARGlideMaxJump(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().glideMaxJump = value;
      callbackContext.success();
    });
  }

  private void setARSkipTrackedRegions(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().skipTrackedRegions = value;
      callbackContext.success();
    });
  }

  private void setARSkipRefreshMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().skipRefreshMs = value;
      callbackContext.success();
    });
  }

  private void setARSkipMaxResults(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().skipMaxResults = value;
      callbackContext.success();
    });
  }

  private void setARSkipMaxSpeedPercent(JSONArray args, CallbackContext callbackContext) throws JSONException {
    float value = (float) args.getDouble(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().skipMaxSpeedPercent = value;
      callbackContext.success();
    });
  }

  private void setARSkipLookWhileMoving(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().skipLookWhileMoving = value;
      callbackContext.success();
    });
  }

  private void setARShowSkippedShade(JSONArray args, CallbackContext callbackContext) throws JSONException {
    boolean value = args.getBoolean(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().showSkippedShade = value;
      callbackContext.success();
    });
  }

  private void setARPredictionMaxMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().predictionMaxMs = value;
      callbackContext.success();
    });
  }

  private void setARDecodingTimeoutMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getArConfig().decodingTimeoutMs = value;
      callbackContext.success();
    });
  }

  private void setQrEffort(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().QR.effort = value;
      callbackContext.success();
    });
  }

  private void setQrSmartGrid(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().QR.smartGrid = value;
      callbackContext.success();
    });
  }

  private void setQrDeblur(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().QR.deblur = value;
      callbackContext.success();
    });
  }

  private void setDatamatrixEffort(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().Datamatrix.effort = value;
      callbackContext.success();
    });
  }

  private void setDatamatrixSmartGrid(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().Datamatrix.smartGrid = value;
      callbackContext.success();
    });
  }

  private void setDatamatrixDeblur(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().Datamatrix.deblur = value;
      callbackContext.success();
    });
  }

  private void setPdf417Effort(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().PDF417.effort = value;
      callbackContext.success();
    });
  }

  private void setPdf417Deblur(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().PDF417.deblur = value;
      callbackContext.success();
    });
  }

  private void setAztecSmartGrid(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().Aztec.smartGrid = value;
      callbackContext.success();
    });
  }

  private void setAztecDeblur(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().Aztec.deblur = value;
      callbackContext.success();
    });
  }

  private void setCode128Deblur(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().code128Deblur = value;
      callbackContext.success();
    });
  }

  private void setDecodingTimeoutMs(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int value = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().decodingTimeoutMs = value;
      callbackContext.success();
    });
  }

  private void getLocationCornerRadius(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.locationCornerRadius));
    });
  }

  private void getShowFrameCandidates(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.isShowFrameCandidatesEnabled()));
    });
  }

  private void isAutoBoostEnabled(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(BarkoderConfig.IsAutoBoostEnabled()));
    });
  }

  private void getResultConfirmationResetOnNewBarcodeMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getResultConfirmationResetOnNewBarcodeMs());
    });
  }

  private void getScanLayout(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().scanLayout);
    });
  }

  private void getARUseGyroscope(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().isUseGyroscope()));
    });
  }

  private void getARHideOutsideScanArea(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().isHideOutsideScanArea()));
    });
  }

  private void getARCornerRadius(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().cornerRadius));
    });
  }

  private void getARScanLayoutAutoAccept(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().isScanLayoutAutoAccept()));
    });
  }

  private void getARScanLayoutTextInside(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().isScanLayoutTextInside()));
    });
  }

  private void getARLocationTransitionAcceleration(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getLocationTransitionAcceleration()));
    });
  }

  private void getARLocationTransitionDeceleration(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().getLocationTransitionDeceleration()));
    });
  }

  private void getARAppearDurationMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().appearDurationMs);
    });
  }

  private void getARAppearStartPercent(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().appearStartPercent);
    });
  }

  private void getARAppearCurve(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().appearCurve);
    });
  }

  private void getARRevealMaxSpeedPercent(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().revealMaxSpeedPercent));
    });
  }

  private void getARGlideMaxJump(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().glideMaxJump));
    });
  }

  private void getARSkipTrackedRegions(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().skipTrackedRegions));
    });
  }

  private void getARSkipRefreshMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().skipRefreshMs);
    });
  }

  private void getARSkipMaxResults(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().skipMaxResults);
    });
  }

  private void getARSkipMaxSpeedPercent(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().skipMaxSpeedPercent));
    });
  }

  private void getARSkipLookWhileMoving(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().skipLookWhileMoving));
    });
  }

  private void getARShowSkippedShade(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(String.valueOf(barkoderView.config.getArConfig().showSkippedShade));
    });
  }

  private void getARPredictionMaxMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().predictionMaxMs);
    });
  }

  private void getARDecodingTimeoutMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getArConfig().decodingTimeoutMs);
    });
  }

  private void getQrEffort(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().QR.effort);
    });
  }

  private void getQrSmartGrid(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().QR.smartGrid);
    });
  }

  private void getQrDeblur(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().QR.deblur);
    });
  }

  private void getDatamatrixEffort(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Datamatrix.effort);
    });
  }

  private void getDatamatrixSmartGrid(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Datamatrix.smartGrid);
    });
  }

  private void getDatamatrixDeblur(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Datamatrix.deblur);
    });
  }

  private void getPdf417Effort(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().PDF417.effort);
    });
  }

  private void getPdf417Deblur(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().PDF417.deblur);
    });
  }

  private void getAztecSmartGrid(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Aztec.smartGrid);
    });
  }

  private void getAztecDeblur(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().Aztec.deblur);
    });
  }

  private void getCode128Deblur(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().code128Deblur);
    });
  }

  private void getDecodingTimeoutMs(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(barkoderView.config.getDecoderConfig().decodingTimeoutMs);
    });
  }

  private void checkScanLayout(JSONArray args, CallbackContext callbackContext) throws JSONException {
    callbackContext.success(Barkoder.CheckScanLayout(args.getString(0)));
  }

  private void resetScanLayout(JSONArray args, CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.resetScanLayout();
      callbackContext.success();
    });
  }

  private void acceptScanLayout(JSONArray args, CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.acceptScanLayout();
      callbackContext.success();
    });
  }

  private void configureScanLayoutButtons(JSONArray args, CallbackContext callbackContext) throws JSONException {
    JSONObject options = args.optJSONObject(0);
    if (options == null) options = new JSONObject();

    final boolean visible = options.optBoolean("visible", true);

    // The frame and corner radius come in points; the SDK lays the buttons out in pixels
    final float density = this.cordova.getActivity().getResources().getDisplayMetrics().density;
    RectF frame = null;
    JSONObject frameObject = options.optJSONObject("frame");
    if (frameObject != null) {
      float x = (float) frameObject.getDouble("x");
      float y = (float) frameObject.getDouble("y");
      float width = (float) frameObject.getDouble("width");
      float height = (float) frameObject.getDouble("height");
      frame = new RectF(x * density, y * density, (x + width) * density, (y + height) * density);
    }

    // A null title or icon, and a 0 color, keep the SDK's default
    final String[] titles = { stringOrNull(options, "resetTitle"), stringOrNull(options, "acceptTitle") };
    final Drawable[] icons = { drawableOrNull(stringOrNull(options, "resetIcon")), drawableOrNull(stringOrNull(options, "acceptIcon")) };
    final int titleColor = colorOrDefault(stringOrNull(options, "titleColor"));
    final int[] colors = {
      colorOrDefault(stringOrNull(options, "resetColor")),
      colorOrDefault(stringOrNull(options, "acceptColorWaiting")),
      colorOrDefault(stringOrNull(options, "acceptColorRequired")),
      colorOrDefault(stringOrNull(options, "acceptColorComplete"))
    };
    final float cornerRadiusPixels = options.has("cornerRadius") && !options.isNull("cornerRadius")
      ? (float) options.getDouble("cornerRadius") * density : -1f;
    final RectF buttonsFrame = frame;

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.configureScanLayoutButtons(visible, buttonsFrame, titles, icons, titleColor, colors, cornerRadiusPixels,
        state -> cordova.getActivity().runOnUiThread(() -> {
          webView.loadUrl("javascript:cordova.fireDocumentEvent('barkoderScanLayoutStateChangedEvent', "
            + BarkoderUtil.scanLayoutStateToJson(state) + ")");
        }));
      callbackContext.success();
    });
  }

  private void setRoiExposureMetering(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int sizePercent = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.setROIExposureMetering(sizePercent);
      callbackContext.success();
    });
  }

  private void setOcrTextLanguages(JSONArray args, CallbackContext callbackContext) throws JSONException {
    JSONArray values = args.getJSONArray(0);
    String[] languages = new String[values.length()];
    for (int i = 0; i < values.length(); i++) {
      languages[i] = values.getString(i);
    }

    this.cordova.getActivity().runOnUiThread(() -> {
      barkoderView.config.getDecoderConfig().OCRText.languages = languages;
      callbackContext.success();
    });
  }

  private void addMLModelFile(JSONArray args, CallbackContext callbackContext) throws JSONException {
    StringBuilder error = new StringBuilder();
    int result = Barkoder.AddMLModelFile(mlModelTypeOf(args.getInt(0)), args.getString(1), args.isNull(2) ? null : args.getString(2), error);
    callbackContext.success(mlModelResult(result, error));
  }

  private void addMLModelData(JSONArray args, CallbackContext callbackContext) throws JSONException {
    byte[] data;
    try {
      data = android.util.Base64.decode(args.getString(1), android.util.Base64.DEFAULT);
    } catch (IllegalArgumentException ex) {
      callbackContext.error("Missing or invalid argument: base64");
      return;
    }
    StringBuilder error = new StringBuilder();
    int result = Barkoder.AddMLModelData(mlModelTypeOf(args.getInt(0)), data, args.isNull(2) ? null : args.getString(2), error);
    callbackContext.success(mlModelResult(result, error));
  }

  private void addMLModelFolder(JSONArray args, CallbackContext callbackContext) throws JSONException {
    StringBuilder error = new StringBuilder();
    int result = Barkoder.AddMLModelFolder(mlModelTypeOf(args.getInt(0)), args.getString(1), error);
    callbackContext.success(mlModelResult(result, error));
  }

  private void setMLModel(JSONArray args, CallbackContext callbackContext) throws JSONException {
    StringBuilder error = new StringBuilder();
    int result = Barkoder.SetMLModel(mlModelTypeOf(args.getInt(0)), args.getInt(1), error);
    callbackContext.success(mlModelResult(result, error));
  }

  private void setMLModelByName(JSONArray args, CallbackContext callbackContext) throws JSONException {
    StringBuilder error = new StringBuilder();
    int result = Barkoder.SetMLModelByName(mlModelTypeOf(args.getInt(0)), args.getString(1), error);
    callbackContext.success(mlModelResult(result, error));
  }

  private void getOcrTextLanguages(CallbackContext callbackContext) {
    this.cordova.getActivity().runOnUiThread(() -> {
      String[] languages = barkoderView.config.getDecoderConfig().OCRText.languages;
      callbackContext.success(new JSONArray(languages != null ? Arrays.asList(languages) : new ArrayList<String>()));
    });
  }

  private void getAvailableTextLanguages(CallbackContext callbackContext) {
    String[] languages = Barkoder.GetAvailableTextLanguages();
    callbackContext.success(new JSONArray(languages != null ? Arrays.asList(languages) : new ArrayList<String>()));
  }

  private void getMLModelCount(JSONArray args, CallbackContext callbackContext) throws JSONException {
    callbackContext.success(Barkoder.GetMLModelCount(mlModelTypeOf(args.getInt(0))));
  }

  private void getMLModelInfo(JSONArray args, CallbackContext callbackContext) throws JSONException {
    // The SDK gives the model's information as JSON; null for a wrong index
    String info = Barkoder.GetMLModelInfo(mlModelTypeOf(args.getInt(0)), args.getInt(1));
    if (info != null && !info.isEmpty()) {
      callbackContext.success(new JSONObject(info));
    } else {
      callbackContext.sendPluginResult(new PluginResult(PluginResult.Status.OK, (String) null));
    }
  }

  private void getMLModel(JSONArray args, CallbackContext callbackContext) throws JSONException {
    callbackContext.success(Barkoder.GetMLModel(mlModelTypeOf(args.getInt(0))));
  }

  private void setBarcodeTypeDecodingMethod(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int barcodeTypeOrdinal = args.getInt(0);
    Barkoder.DecodingMethod method = decodingMethodOf(args.getInt(1));

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                barkoderView.config.getDecoderConfig());

        if (specificConfig != null) {
          specificConfig.decodingMethod = method;
          callbackContext.success();
        } else {
          callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "");
        }
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
      }
    });
  }

  private void getBarcodeTypeDecodingMethod(JSONArray args, CallbackContext callbackContext) throws JSONException {
    int barcodeTypeOrdinal = args.getInt(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      try {
        final Barkoder.SpecificConfig specificConfig = BarkoderUtil.getSpecificConfigRefFromBarcodeTypeOrdinal(barcodeTypeOrdinal,
                barkoderView.config.getDecoderConfig());

        if (specificConfig != null) {
          callbackContext.success(decodingMethodValue(specificConfig.decodingMethod));
        } else {
          callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "");
        }
      } catch (Exception ex) {
        callbackContext.error(BarkoderErrors.BARCODE_TYPE_NOT_FOUNDED + "Error: " + ex.getMessage());
      }
    });
  }

  private void setCustomOptionString(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String option = args.getString(0);
    String value = args.getString(1);

    this.cordova.getActivity().runOnUiThread(() -> {
      callbackContext.success(Barkoder.SetCustomOptionString(barkoderView.config.getDecoderConfig(), option, value));
    });
  }

  private void getCustomOptionString(JSONArray args, CallbackContext callbackContext) throws JSONException {
    String option = args.getString(0);

    this.cordova.getActivity().runOnUiThread(() -> {
      String value = Barkoder.GetCustomOptionString(barkoderView.config.getDecoderConfig(), option);
      callbackContext.success(value != null ? value : "");
    });
  }

  private void setGlobalOption(JSONArray args, CallbackContext callbackContext) throws JSONException {
    callbackContext.success(Barkoder.SetGlobalOption(globalOptionOf(args.getInt(0)), args.getInt(1)));
  }

  private void getGlobalOption(JSONArray args, CallbackContext callbackContext) throws JSONException {
    callbackContext.success(Barkoder.GetGlobalOption(globalOptionOf(args.getInt(0))));
  }

  private void addMLModelAsset(JSONArray args, CallbackContext callbackContext) throws JSONException {
    StringBuilder error = new StringBuilder();
    int result = Barkoder.AddMLModelAsset(this.cordova.getActivity(), mlModelTypeOf(args.getInt(0)), wwwAssetPath(args.getString(1)),
      args.isNull(2) ? null : args.getString(2), error);
    callbackContext.success(mlModelResult(result, error));
  }

  private void addMLModelAssets(JSONArray args, CallbackContext callbackContext) throws JSONException {
    StringBuilder error = new StringBuilder();
    int result = Barkoder.AddMLModelAssets(this.cordova.getActivity(), mlModelTypeOf(args.getInt(0)), wwwAssetPath(args.getString(1)), error);
    callbackContext.success(mlModelResult(result, error));
  }

  // How a 1D barcode type is read, by its number (BarkoderDecodingMethod)
  private static Barkoder.DecodingMethod decodingMethodOf(int value) throws JSONException {
    Barkoder.DecodingMethod[] methods = Barkoder.DecodingMethod.values();
    if (value < 0 || value >= methods.length) {
      throw new JSONException("Missing or invalid argument: method");
    }
    return methods[value];
  }

  private static int decodingMethodValue(Barkoder.DecodingMethod method) {
    return method != null ? method.ordinal() : 0;
  }

  // A global option of the lib by its number (BarkoderGlobalOption)
  private static int globalOptionOf(int value) throws JSONException {
    if (value < Barkoder.Config.GlobalOption_SetMaximumThreads || value > Barkoder.Config.GlobalOption_SetMaximumTotalThreads) {
      throw new JSONException("Missing or invalid argument: option");
    }
    return value;
  }

  // A path in the app's www folder: Cordova puts it in the APK's assets, under www/
  private static String wwwAssetPath(String path) {
    String relative = path;
    while (relative.startsWith("/")) {
      relative = relative.substring(1);
    }
    return "www/" + relative;
  }

  // The ML model type by its number (BarkoderMLModelType)
  private static Barkoder.BKModelType mlModelTypeOf(int value) throws JSONException {
    for (Barkoder.BKModelType type : Barkoder.BKModelType.values()) {
      if (type.getValue() == value) {
        return type;
      }
    }
    throw new JSONException("Missing or invalid argument: type");
  }

  // The result of an ML model call: the SDK's number and its error text
  private static JSONObject mlModelResult(int result, StringBuilder error) throws JSONException {
    JSONObject resultJson = new JSONObject();
    resultJson.put("result", result);
    resultJson.put("error", error.toString());
    return resultJson;
  }

  // A hex color, or 0 (the SDK's default) when it's missing or not a color
  private static int colorOrDefault(String hexColor) {
    Integer color = BarkoderUtil.hexColorToIntColorOrNull(hexColor);
    return color != null ? color : 0;
  }

  private static String stringOrNull(JSONObject object, String key) {
    return object.has(key) && !object.isNull(key) ? object.optString(key) : null;
  }

  private Drawable drawableOrNull(String base64) {
    Bitmap bitmap = BarkoderUtil.decodeBase64BitmapOrNull(base64);
    return bitmap != null ? new BitmapDrawable(this.cordova.getActivity().getResources(), bitmap) : null;
  }
}
