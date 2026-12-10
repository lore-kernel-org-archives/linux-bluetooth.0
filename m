Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898124;
	b=H3NRuH8/LNDXJu0jMOYDl7wpQKai1RfAfisCvz/vcCxfLCtkobxPp1bABJ79eqoXDfOf
	 aFzw90rYzqoqEXRErJgLKFz2azoac02aswZJK8zOGdIaVU1FZKN7Um47/3ZCS5GO5/9Ts
	 yJIYuxT1/+zsO+2sdjc/B/16bHacCsqi4dZiV31GDdsj+le28+/kL3+6lCzWauD57Nom1
	 jVZXS+OZeKvqXCxVt6SpPaCHDpKDktcpKWxTFYdzM1tx14xhnNmvCrKTVkd9YfwQVNkrT
	 6dQNIDVsFNelObKoIF3vX7Ac8RBa8FjWGxU0z4LeN2NboNCQt20LEttS89Fti1mPgHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
	b=N3pr/cSo/rvVuju26XVxNf4FmQ3MjxF4L2uYmChGjS6/LDv1GNjfGHbfVoWRDJn/jCmz
	 hBRsbi8YBCf6ciwF2iYazDXZJ2dnDBH86ATZkjbLGN8PSgk4Dol6Y0ErmWTW0GYUfv9Pd
	 Qs9yLfRtV4JqcXQAC/F3HACXQ2SyMdCN2FJVkaulU+JYljC/GRcuWZgNgQQGxTTeJG3D0
	 aWbvOYX1WPsIx+isUAiABzTADViUncp6S5GLg3o9e4AgagQuPYDgfHDN/pQKoG/t2K8jz
	 oqr9wBfsMJV7hZhC4P+LSgSPgEIFG8pJ9nU7DwqW3UrfUjl1sqj+laTsHxhyLXOayNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlLrIcBh;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39183606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39183606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlLrIcBh
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-49d611f6938so104705f8f.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898123; x=1797502923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=dlLrIcBhAQJmso2TjEuBrBda+2+DX8UUXd04pFZoVM2aNIvN03srmV1lom3z194cm+
         rnvA5DolHFonwZmIqIA0OO0tbBoANrHZp0eZCzXkw9tiXfyJx67jgDxR57M0qNQ39slu
         WS9hcPxlI8aFyjc6DEV05JmIjRbdFfcGjeLJuixICVtrn6fjEcgy4jyiAjwPupcTS+qL
         SBZZ5N4Kx5AfFagneDWJsWZUTA6htaGINojYnZNa+PY5RHXpi+pPNPHJubmsbdoVkmzJ
         7csr/NvSWNpwmJoGJRbmTSfbMULCVnyFnouNgyECz1vKPioNil7+fseM0oXtZnLNMGGh
         F8mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898123; x=1797502923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CgFdJ/w5RFl2fQAAaJPNDoXClEyY1LFE+d7x7JeMAGM=;
        b=DwSK7BDClIyseuTvMClGqTjw0QGF2rzKMcDYo8GujGuwWt/L4EuZ+rBB1rbwSld0Af
         foeV1lS18MUdZKarpLr2O8WPHObkqR0eq6qi3xoU60dZiwFYG1kkM7aS5fGVahpfzacF
         gM0uUkuraH0aRZeKYza9NM080Ni+RuuMbxj+DElMpDSQfFRkB5GS9PMAXP0ZNAzT7Lmy
         luefu7mY5zUiTYz7B3NyjYt9A6RYWJWX//7cKbKMwDP01FoyfOo60lbwT7XPOQmHHBcE
         aZf1dLPwJglnTV1CJARoumEgcG93KMPSVzgBarZzpml6EaIdWGLM2sRsiIkgEnXimDV2
         qd5g==
X-Gm-Message-State: AB4q+uEPC0OMYkbqd/Ot9QPVWu17TNt8ZcJ+4ccoG71cGySJRgpKfTVc
	+Lhw4Zbnk1uhgxdLHLDNix1oPL5CW6/elXnnefjyPeTXHTSXVWPxm7qO5x0xpEZwr5qdYA==
X-Gm-Gg: AZFdTZcHAnLbWKaB/vUhKIeYpNhFiRg3NBo18gjYOaFGiLuVmEYYOwYGX8w8TDpoqBx
	j+2jDJmpFmcYzF2TSnQ+Zu14Rda2q8HExlY+fSZ05VSZLCm1JP/WA7TeLf2aXTcjP7tE/Oe79qP
	ZxCHmeETBscnBsuhvHvieHmoQXOw1EL/D07kZJfb9LQXuUewKMucyjdKiVkrypMhbMrRPZOLChX
	1QRLSO99Nlcko3gFBmYkoJq2eX+G1P9ECFIAeM8mMihJpTvxxU55Wlc5/KqJyrPZPMaFdb6sco/
	WRFtynDsZ3JuPssskSyPJgjEzw0U/7I/WfkufMEO6CsaClWximkhgY59fJFwypAXxKwK+JZ9cpd
	0c60VRzx9LTa0uTT3/x6SB4SJ4QpmQYwxMvl3Ms3w2Xy/qyvH1xg1VVuOirjDuDs2J+0+PlzxYi
	nqD85LRMfGedC4GxQLjivC59xKKqyKlLmtKZ/k1WVayc2916Hqy2gBItQaI5+GDuKUXzOsYxxm2
	lvR0S1vewkkFNdrpkvKQFfl+w+yQUSVorWfHZ2zJHJs2/Nq4/Wxln2vXYySCg+1A2fkHID+EA4/
	3hK4sSRlLuyUsdpQYisQHoKPalPmlPsN0PI=
X-Received: by 2002:a5d:5c04:0:b0:490:540:f95f with SMTP id ffacd0b85a97d-4e0f8eba6bdmr7080398f8f.5.1796898122232;
        Thu, 10 Dec 2026 02:22:02 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c20sm13264360f8f.6.2026.12.10.02.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:22:01 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v14 1/5] Bluetooth: hci: Add Periodic Advertising with Responses definitions
Date: Thu, 10 Dec 2026 11:21:46 +0100
Message-ID: <20261210102150.609893-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210102150.609893-1-rolandschober1968@gmail.com>
References: <20261210102150.609893-1-rolandschober1968@gmail.com>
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

