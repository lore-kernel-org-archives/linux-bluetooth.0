Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523473;
	b=RtmfkPj9DqXQ/jSJEQEaPo4pKIF7WjsonsA/Hi4adgPQshKW1uFh5Qh9ADlkCxPS2UGb
	 hJgzBSSVwSc4k25gcGgrEejTxkVRmH2rjucI9Ib5Jg8c0yVfOwAZODp/NMegoK9nW7ZxX
	 kZ1YwXHsJjfNza9x4iVrKz7L+HHfMbe9ZK+4LxycdL6eXTn7JyTRC/m+7rZTjq6cUW1u5
	 du9YLijO3RtYAP4x07Aq3L/0n71laT9aN4+E+/ncdaoDrLKg+dj3ilDUU+W26HphQ8rph
	 xM0BeBAtr3OiJjPFXeC+IiBxVgHOVLyOqVr+yVktDaxBhQlmZqdIeoCfh+SC1dm/B1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
	b=HmjR2CSm2IZQ3iHuHI5+Zzux3hol4VELOZtHlQdkC0tOQIQ6Jr3SdBibFHgEy8xIE12P
	 HO2fFOo8hu29oSBzpEyg/7w8w9g7Ce2CZRxKjtOHkjRnH6r7lrCDKpqCVTPsGDj6Kw5xh
	 d6b/nWlfX3s7EqmGYi/dCaRkbdtFXjeT08EU/dk1Zd+Tos1zLG9ErKWBdXzq0tVmLZxn5
	 OEiU9X64bhw3Nk7BzPCK/+0Hu7n5YXzoRwhLRExaGwg5Q+jj+PGDyt5Olb1apAqlqM5S6
	 Z26BUOsaQP45yEzLmD+yyWvcbsYjpnyq3njx1aiKjVn94zkLVlPavexg1QnnXZb7nFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpqfY5ee;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFBA606A335
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 05:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFBA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpqfY5ee
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f16c7562e9so82323f8f.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 21:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523471; x=1799128271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=bpqfY5eeWlMudCqBj6GdQACjwDi+1P1Emfb5G7+pwkLPQzv4zyir/RJPF4YKB4dM5w
         IzacvM2dt/BIhoW2S07qoKItvSl0HXtuNFstdZ6oR6f9b8Dmg3GL1z8x26IsMoGKtvAf
         wNWn2OVI9XiwbzZLjrfHhhXJPeNc2SNYMy3mOF/uDUMooE5GuEDxHlwdmuXMPSVQ+lsk
         wzr98+QCTXGi7A7vqXHdKFnc0bOS5dtTv59rWWIz1kTBImfWHmlPEBO14zCizLGuObuU
         OJqClXD75ftYImadDSorYM7Wjv6n2dp0dl72g6T+luEqoeks+7GduRDWiGpjD0hBEdf4
         vHyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523471; x=1799128271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKFHAlKki1J5oKGpCvKOWkhZeP1R0uhgPUA/ledI7gg=;
        b=sT+efNeLAkXmvSGHgSBDsZW9YXUpPXcAxCa02UNw3GT5LOO+bW+4hcwsxw8ggCuBiq
         GpOtNWUWlDfH8UIhjnXR2W8TemCLskGp5fqoEgyG5aQa185CA1eSXwu0B1ruiJK989DJ
         s4g9HtW3qqjfdKTPAOZ/KIE9kuIz97bjiExv+CDKAS0WhjUkRxZ0XuGjMCJAyoNkT9kN
         DxynZ8jyM32b2ym12ZLOW5/ZfFrg3JUevxUzSXA71k1tyqUaWVOlQTFQOl0hWXzCC/da
         jniBTcPmJvFxMIJIFBlOF6MuerbLklrqhuwnzo3o4L1Uj7w/3wR4rWcu4W1zxV4OnUWr
         TpZw==
X-Gm-Message-State: AB4q+uEF57Z/HwBWFdAGkctxrfZmKGEBdA2FlBvBotJcTK62HUBAbvzW
	Los1FgpdAcbX9wan1Jvon4d8jKjPCImzfCRUuGBzkKhnmlXwLIWDvK+OTdRX/w==
X-Gm-Gg: AZFdTZcUQvnrJu8x8bN7WsZlWp6MTjdulDCBw9dzGsmd6hpCPw497O6AHqyjjCP9Yo1
	AVwN+chX0Bok2mtqtqPBpF/1ZKf0qbvIEk1MtOgLCt6OIGlXZAkVVvw4H+zMVM8DH87NVccYEtu
	Yzq29jVfZoaum8iTjXAc7rlyjBNKlUR36lQOdVOJsNsTf/fut7p3YqcoVTRv2nk/MkJDkvjMRMQ
	cCqkhj6wLgZuz5IxlU4jj5uHLUfb3hq0Rur0ZITC62YwA7O+ku0cwFjyekYbPsIR481e7HjZBiw
	YbVvC34NfzgwyUpsj4uvoXOeck1m9Q5Oc9a64gNOPS4kJCtDxlHGzZAD+HI5oNJh25XseloVwVs
	X1A6m0OrMI//ePcmXZaTMMgT6QTuvPVtJ9gbeTRnqsNc1vMfA4SOJW8NVsUwh08fWTf8XXl3Xr7
	YsPTiwVLhlPTBl1DLqeyBC9AbeH3ldL6TdDwzZWonrmgpOd+PUtCwU9Kf52LhPd48/E/Ibq3Esh
	vFY+h9FEjHgxKw5ugOpYfQY+lCrqFuFQqokWFdZInQ3c6cWIbQCS6uWeVLmwPJlISJUPyYHRzUA
	6FlYKn+3b/n/G8h+W893lfKSU9bPo18XcbDiNZVhyihSuB91xqLmGe6klZ8vKh1zilYTNpWwBTQ
	=
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr254718015e9.0.1798523470995;
        Mon, 28 Dec 2026 21:51:10 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3aa:b900:7d93:2466:f67f:f0ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm530955335e9.4.2026.12.28.21.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:51:10 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v6 1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Tue, 29 Dec 2026 06:50:55 +0100
Message-ID: <20261229055100.922426-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229055100.922426-1-rolandschober1968@gmail.com>
References: <20261229055100.922426-1-rolandschober1968@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the HCI definitions of the advertiser side of Periodic Advertising
with Responses (PAwR), from the Bluetooth Core Specification 5.4:

 - the LE feature bit of the PAwR advertiser;
 - LE Set Periodic Advertising Parameters [v2], which adds the subevent
   and response slot timing to the periodic advertising parameters;
 - LE Set Periodic Advertising Subevent Data, by which the host hands
   the controller the data of the next subevents;
 - LE Periodic Advertising Subevent Data Request, by which the
   controller asks for that data;
 - LE Periodic Advertising Response Report, which carries the responses
   received in the response slots of a subevent.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci.h      | 58 ++++++++++++++++++++++++++++++++
 include/net/bluetooth/hci_core.h |  3 ++
 2 files changed, 61 insertions(+)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index a189f264ddfe..762c9d052cba 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -679,6 +679,7 @@ enum {
 #define HCI_LE_ISO_BROADCASTER		0x40
 #define HCI_LE_ISO_SYNC_RECEIVER	0x80
 #define HCI_LE_LL_EXT_FEATURE		0x80
+#define HCI_LE_PAWR_ADVERTISER		0x08	/* byte 5 */
 #define HCI_LE_CS			0x40
 #define HCI_LE_CS_HOST			0x80
 #define HCI_LE_SCI			0x01	/* byte 9 - Shorter Connection Intervals */
@@ -2314,6 +2315,37 @@ struct hci_cp_le_set_host_feature {
 	__u8     bit_value;
 } __packed;
 
+struct hci_le_per_adv_subevent_data {
+	__u8    subevent;
+	__u8    response_slot_start;
+	__u8    response_slot_count;
+	__u8    data_len;
+	__u8    data[] __counted_by(data_len);
+} __packed;
+
+/* What fits one command next to handle and num_subevents */
+#define HCI_MAX_PER_ADV_SUBEVENT_DATA_LEN	253
+
+#define HCI_OP_LE_SET_PER_ADV_SUBEVENT_DATA	0x2082
+struct hci_cp_le_set_per_adv_subevent_data {
+	__u8    handle;
+	__u8    num_subevents;
+	__u8    subevents[];
+} __packed;
+
+#define HCI_OP_LE_SET_PER_ADV_PARAMS_V2		0x2086
+struct hci_cp_le_set_per_adv_params_v2 {
+	__u8    handle;
+	__le16  min_interval;
+	__le16  max_interval;
+	__le16  periodic_properties;
+	__u8    num_subevents;
+	__u8    subevent_interval;
+	__u8    response_slot_delay;
+	__u8    response_slot_spacing;
+	__u8    num_response_slots;
+} __packed;
+
 #define HCI_OP_LE_READ_ALL_LOCAL_FEATURES	0x2087
 struct hci_rp_le_read_all_local_features {
 	__u8    status;
@@ -3400,6 +3432,32 @@ struct hci_evt_le_big_info_adv_report {
 	__u8    encryption;
 } __packed;
 
+#define HCI_EVT_LE_PER_ADV_SUBEVENT_DATA_REQ	0x27
+struct hci_evt_le_per_adv_subevent_data_req {
+	__u8    handle;
+	__u8    subevent_start;
+	__u8    subevent_data_count;
+} __packed;
+
+struct hci_le_per_adv_response {
+	__s8    tx_power;
+	__s8    rssi;
+	__u8    cte_type;
+	__u8    response_slot;
+	__u8    data_status;
+	__u8    data_len;
+	__u8    data[] __counted_by(data_len);
+} __packed;
+
+#define HCI_EVT_LE_PER_ADV_RESPONSE_REPORT	0x28
+struct hci_evt_le_per_adv_response_report {
+	__u8    handle;
+	__u8    subevent;
+	__u8    tx_status;
+	__u8    num_responses;
+	__u8    responses[];
+} __packed;
+
 #define HCI_EVT_LE_ALL_REMOTE_FEATURES_COMPLETE 0x2b
 struct hci_evt_le_read_all_remote_features_complete {
 	__u8    status;
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..00f310265bcf 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2163,6 +2163,9 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 /* Periodic advertising support */
 #define per_adv_capable(dev) (((dev)->le_features[1] & HCI_LE_PERIODIC_ADV))
 
+/* Periodic Advertising with Responses support */
+#define pawr_adv_capable(dev) ((dev)->le_features[5] & HCI_LE_PAWR_ADVERTISER)
+
 /* CIS Master/Slave and BIS support */
 #define iso_capable(dev) (cis_capable(dev) || bis_capable(dev))
 #define iso_enabled(dev) (le_enabled(dev) && iso_capable(dev))
-- 
2.47.3

