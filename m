Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894241;
	b=OM4aXfqYjM9keSUg5bYp10yMM1s5TpZ1WLn8TwrC+R0G0rW0OCZ2G8v9WTgKaIaXPChe
	 Dn2pR+kMvH6eb9lbDeqj+ZMA+mtWaeVXY0Vn2KLSouhI7jIHwsD4IhaozfA0cqPTBZ2tG
	 oPICkwoWbbgdTYpEKHuDluIl6/6omcuqFUkmFYj56XBJMD3883OQkSLEe5sJs8XoZmSGk
	 8QM0Egd4Ef4dSyaRqFAECq2YVt7tDJSCyN1cYOR2fHjZMPXb+3M9L3IsjLBjS1Mhe/Gc9
	 0ke1y10R55lmpG57BDmzOOTlxX7JQVMgrcsEZYle/BERdqy3XyDSuCurB/xf2JQ8GKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=IghQSke8r0rHhCVJnHzj5OqMwIZS17AWUxU9D3TIE1ghRtswuJOrzQP3UYdl/qfQbFCl
	 a5sf35guchEZ1VkN4sETKd4LJWl+dZlO6DeOfy08D8L60LlUwp105zbSnk4FCdpzJZJEy
	 DFhoNE3UUfWmYsqPdPydDR9fvEFpWIjWhdpCjMAXQgpX7JlWBR7iSv2uzRPpehnSV8xht
	 tci+olAgeEf7e8ftgQgPJzM2wx3bumAbPdZ9dcYYhPcs4P9njzwr4NaH3F189E8KIWKkQ
	 agKdrEOnFnspRPKFo3/8UmlvcArwq39YHH+p8wL4LF/EviVRBIaJO4WfxZeiiNtqG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUDFEzmn;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E776E606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 09:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E776E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUDFEzmn
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49355a50d11so134052f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 01:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894239; x=1797499039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=AUDFEzmnYeVmrQ46g0gEWXjw7P6yYHBgCFz4zgvg5KPBdeqLf01hjUpnhc32lNqA95
         CeebuAlawxPJf9u8+ctKZvlIUbXSOoWahmQW5ZSoXldw9czFNHWc3anHuTtl77vLbR8J
         pC++Hylo+5LsLPRZ4oBiaWnh0ZKnXWbb9npCCUD2uVSRc3sBGfWgh2VaNZLpZN1ZQMzN
         sQksjsBmpsaRAfllVyp5pwcylH+Kl0h609b5+tGQuNwHMIkdcAbdT+T/YBe6JvI/0kOS
         Oi6nrpbPUQIJUAwZS1F52Zv1NLEWBWbdl94HoZ321zK2XzBX39MzW8rs+mqO++PYBi3p
         u6kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894239; x=1797499039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=T4XqwmXqlTEpVmCRqWVmG0T+lg8B3YnZW8DqdPC6JfRUl+ulTSyMAkURtQl7FXjeyV
         t++43WQTOesfNSivzmQZ5nfWouJpQ1Gpfd9zLeNCijdVkLxGs3BixeUgGngOaCy9Y5oj
         Wv3EMXHIEnStV5FO8xzke6F5bPJ9wFaR4uqiQAw7ni6wnY2FJQnoQhst0rd1D3VhX9DM
         5X7TbfmMCckcngahKdH1Dl4AiM3ywryTG14ax1BrxT3m+klTybn6nWKCVJ/NJYpTRUBI
         ue8cv6QZ9ZnfrDr0f8fpEcBksLLyJWf6Hog/80e3X+ToE6R2kgmDTgM0oVME1JLiCNjg
         srlg==
X-Gm-Message-State: APuU4Z/IzMgR/x/6r8D5c5qf09iYuGWQ4ddZ/jlxQl0TT13ukqTH//+J
	e7+AE2MJ9cfJqdQOBwGt7QJxgp1ypinhjvMTz96xiv0VGu7BOLkeWy0JvX3E5lKWnwn+4A==
X-Gm-Gg: AZFdTZetvcVlpPGv8DvlzBFo4jW+aA+MKsljaE1/qYWwBsyqdo2Ib6ImXwI+y5e5aa+
	lltnLyei08CMJDUZOGoiRQsr0/vB+4BYbPskqjTZujGjoSTTNuw6T7tBTvAW7TFbo47Ry7aQQjH
	n3Ihw6q0RtUy8oWB69mlPZvJyvQ+8hUjaIaWylYWv2p3S/EYv0W9ogedz9w07MLJMnSu3FblXQx
	LIfkAnnGJv8HRdMbXZ7HrArUJ3P+ZRkZXYbUxcHGkTkMEsJ3m1z+zrRq1QnB67VK+c4n/sZyYWl
	ApjvPcpRJlwJzn8vygU80JK3onq37d0mEgnZogjc+dO94gRHpiAAMa2XnsI5K/u/lA3ya4Ve5NC
	v51AR0pNcu2a2W6C+dq7rCc/zFhi8wKtaBFGpN4aOoEihknPQAV/Egvza/jvvFWb1GPD9GRApqP
	9GG8SIqmYOzuFGYFk/0HTD4gbHZ1eb61+0pZyNwUG1hFAuqbq4XCLLJdzrihIYWy89eJ0IfeM8L
	C4BBcQov/UeVmrfqj4Vdmz4SmnAXFCB4lfU53UxBeomkyYtEmxbuf3VDp0CznM7ONrFqQrzGfdb
	UIlF93zvsa8funNWFhk6Wii68EDl/eXIZnM=
X-Received: by 2002:a05:600c:e557:20b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc11ef00bfmr41874475e9.2.1796894239093;
        Thu, 10 Dec 2026 01:17:19 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm47966735e9.11.2026.12.10.01.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:17:18 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v13 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Thu, 10 Dec 2026 10:16:59 +0100
Message-ID: <20261210091703.531253-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210091703.531253-1-rolandschober1968@gmail.com>
References: <20261210091703.531253-1-rolandschober1968@gmail.com>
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

