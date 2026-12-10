Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902922;
	b=YlCOrN73VjcpE5+mGIDClCglE7d3D138aenh3m2HCY9Lixiwf5wtNuGY4UthAkzI3Bmy
	 T/uDZAh51p1rv4ZRiAyOcfljW+kc68+qink1HnZ5HBcgKc6WMHRJVxjsLDBMNubkbe1MR
	 13KIUyNxZk8RA7+aXcp/zm94V0U/L0VxliELdh4kqA8DlOaPfWy5HIwPFFt4y5RJ9BbdI
	 Y+Xa0QiTNa1WUifoY8qSj5YLsdmFVUx043jtgjjcav25pzYD088SDlmpwx2z7V1x3xNU7
	 pdeOmxr39xB7XpoXmu/0mp27M8HriyMylgeuvBpwzWfNFmy0ioOjpm4SGk59ptTYhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=UeTfjIDgfYXMCgRJYLCX4spmlSvqAVtsHShGKUMZJd5RbvQZznn+oygWS+xoLlUx3qxs
	 pfdzCZAMbyrs4jWhhEhHo7bq95QGDg4elUq7wgNCsALguWQazOSP9zdUCVXFqxm6JS1sN
	 5jFOu9gFH4b0+nNj5yGRvJz65rb4rg/LtRd1+LGBt42NfFMhlmKJF2meRMig69tRrQatm
	 TmP+Yj7aZ1YzuiyThGxf9YAQyag1e4OdE8LWucXgHPhFojb2X8kHMyRc8+upCSDj+7uyZ
	 RGRu301XHd6igXFiVadeFvfHnbwjgVTxfcbtV0ltLosdgkKF0vSfUxWTTMEXLHsgx0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mijoVUTW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E79606A33A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E79606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mijoVUTW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so1843165e9.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902919; x=1797507719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=mijoVUTWvavo69vQ32Smoy9/b9Z40MOZEY33iM9e/n4n2a4Gumx6fsDG3VGs1ADYov
         P38Eocz1aOoia1OJfVdsvFhHm48bNTPNN1XSl0H2BjedF5esE4/rJ6Iu7eatI3ENEsfg
         1YoIYXVPFxnnrTuIc/8MHBFxLpXZ8G+xt0ZGUdMKptmEbry/jsb6G4pC9wxOOXc0UEww
         EI7neMDBoI5+4B/H5Ighf4RMezRx2NilMHupkMxoFjMUjcPZ7nFa+woi5uxE6Cv5h8iH
         Ovx8o2zaL/IJ4pG3pdtCC395ihybP4TuPT3zptmEbGqJmga6LyxGSAxjAWn3XTflued7
         yPxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902919; x=1797507719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=utqUPP/0W/gnVSZKMRhaxMrzhk8A2cSyNNIr8R5hW0PAYfZSIan6Mpb+43/u8hB6h1
         Wnj93JistZdpKThilYlBRBR+lubS4m7KKtfyftyNLzJ3DuTPaL0hepH8hNZBLz8klsFS
         NNq1ls9UshLGh09646oP+7fxbvYyrw+yKl5Yq/aEu/6j0sySenpbIngbYsf2NnAsQ7xL
         N9GI1eLtyUwEeh7HcLPDgMej6hXoL1g8u2eJNh2UYeR/5CkPvrQcPPFpCrHLXN48ZC0d
         TP+Yhb7M/46Ii257f/Jtp2d+w4nYHXU8f0uDLtNQ7yvWnqB2qvjDe4Zr4bCCBXKuQJ7o
         1pAg==
X-Gm-Message-State: APuU4Z8xLst4dtI+leEQB6w/9lo1MHFBeYkzI2j5dd09AU5S/wwFhR8B
	z6nriF0CjFqnfLil9RmOJm8QhqPNWEZkRtc7EWY7dxQMX8IurmL+m1MBWgnXslkXeEDR+w==
X-Gm-Gg: AZFdTZcLUApOokK2lMozZSJSp2yXLCE/940QLkUp8f20C5XzF4O1B8fFz3xsxb1ph+3
	+g2UxVBeoii5SlaC99PU7AOlHz+Jud61fTAzS84z5kgUuuyXcUsxoQ0LQCFP6woTqi/9aRgtJZN
	bZ7nU4RBEHyPV2AhaeXl/8tyt7uDmNJCfrrRULImw7+JkWTIfLPYcfTSgQRL4EiK2Pc5B3gkF4B
	sVMxGYvhcdZRj8seGifMILHErfUZedU/M2EvCh4qgN7ulRwrTl2y83FhLd2oHwoY3ZU9AxQR1aP
	pC9rMyWOwlf2tjCDxphkWZUSdPVkwtjdLz6JdtYjqw/ojFfUkE6W0ExpG/JnSEKsJy+5uxjHjZd
	9QQ2E2uzI8qeiShFxfCVlxZyOe6isgWwO/c78x87xDMcvAsDzGKKzawIPW+EJ7cXApb7qYAdZ1p
	D9t3FOaubHYIGjyXoMW7J98njgP63ttck/lrcwHZjXIfXZzP5YSX6XSPU4yPrX9Q3T47JvnDd0r
	W9MKnO1T678omEC3/JBkg/YT5TkaoBT2YOMVPHIaTfuTnTmwOF8AFK2jOG/Kyzy5vEVqI7lbvIl
	dbal+jtvY4hY0YhbDFZkzy/a2HuGXOsGUZM=
X-Received: by 2002:a05:600c:a012:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc11e2c181mr76446945e9.0.1796902919063;
        Thu, 10 Dec 2026 03:41:59 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm53899135e9.6.2026.12.10.03.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:41:58 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v15 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Thu, 10 Dec 2026 12:41:41 +0100
Message-ID: <20261210114145.656249-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210114145.656249-1-rolandschober1968@gmail.com>
References: <20261210114145.656249-1-rolandschober1968@gmail.com>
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

 - the LE feature bits of the PAwR advertiser and scanner;
 - LE Set Periodic Advertising Parameters [v2], which adds the subevent
   and response slot timing to the periodic advertising parameters;
 - LE Set Periodic Advertising Subevent Data, by which the host hands
   the controller the data of the next subevents;
 - LE Periodic Advertising Subevent Data Request, by which the
   controller asks for that data;
 - LE Periodic Advertising Response Report, which carries the responses
   received in the response slots of a subevent.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci.h      | 59 ++++++++++++++++++++++++++++++++
 include/net/bluetooth/hci_core.h |  6 ++++
 2 files changed, 65 insertions(+)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780274a5..56fab533ed27 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -659,6 +659,8 @@ enum {
 #define HCI_LE_ISO_BROADCASTER		0x40
 #define HCI_LE_ISO_SYNC_RECEIVER	0x80
 #define HCI_LE_LL_EXT_FEATURE		0x80
+#define HCI_LE_PAWR_ADVERTISER		0x08	/* byte 5 */
+#define HCI_LE_PAWR_SCANNER		0x10	/* byte 5 */
 #define HCI_LE_CS			0x40
 #define HCI_LE_CS_HOST			0x80
 #define HCI_LE_SCI			0x01	/* byte 9 - Shorter Connection Intervals */
@@ -2294,6 +2296,37 @@ struct hci_cp_le_set_host_feature {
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
@@ -3380,6 +3413,32 @@ struct hci_evt_le_big_info_adv_report {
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
index a5a759e8f257..ebe6c8e1e346 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -2161,6 +2161,12 @@ void hci_conn_del_sysfs(struct hci_conn *conn);
 /* Periodic advertising support */
 #define per_adv_capable(dev) (((dev)->le_features[1] & HCI_LE_PERIODIC_ADV))
 
+/* Periodic Advertising with Responses support */
+#define pawr_adv_capable(dev) \
+	((dev)->le_features[5] & HCI_LE_PAWR_ADVERTISER)
+#define pawr_scan_capable(dev) \
+	((dev)->le_features[5] & HCI_LE_PAWR_SCANNER)
+
 /* CIS Master/Slave and BIS support */
 #define iso_capable(dev) (cis_capable(dev) || bis_capable(dev))
 #define iso_enabled(dev) (le_enabled(dev) && iso_capable(dev))
-- 
2.47.3

