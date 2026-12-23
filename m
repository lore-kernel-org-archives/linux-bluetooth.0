Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029629;
	b=JLN4GGaHia9lophzHugOI0+1KmgGwnBJwW66y9g/cPHMhaVBX74+NU2mDBc5cPo5ZVEN
	 zDS1dp+pt55cTqKGi/c8wob1+/RHTQqYC+TXRbGi2S0YUGc4OnOIZXWumgD5Ofb/hR+os
	 YtIJKMs4lZvXooG+xtVXaM5HyjNAvjrMWSUYa8Lyg7gsggjcy2ggik+O32K8Bz3xI/cfX
	 KA8w7BSU+GASHwEbUrA/CwjTyJvf3TztwWnV8XByYtYKbdZzD1RfUCjuCr2ApPsml+Eks
	 irY8X0LX2K4hqiXI6Jj2ZKio0NR6i4FkxMevVMn3e2mfWmAxVoZWWCi++u/b3RgprOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3EhOiM/eYJS+Ry7etaX6w732q8jgS8kR2oWTsl7PlZc=;
	b=Rb9mR4t3aoBgirHpBa5KLCVQhw2uw6Es5sYdv5MEW5cnjeQNdcH51KY5Fe2RUas1ehdP
	 MNNNnrt7QJMrqvu25yiJvH0H7K1gRBaKnEk+jP03GRoHtUobQRZtO7CaYVlFgLM7dq0up
	 wV7jMqtouD5dNyTXJESAJesUtA51pJELlsplxr4LdqR2xtGjQhlzE9sseZeCUjCZPWmPz
	 sftIdCYttYL98AIfTlC3eLllTbsL+luDvUT/BW2fwTVWEidIPac65mBtHlzK6qHB+HMKB
	 96ImzEEskP9k2xgyI6xR2DNnqpRbpdnbMtBS7t86cgXKhCwUQbnNuX/iwtXCbek7Jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeCmsAGi;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CD0606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 12:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeCmsAGi
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f12167a28aso75015f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 04:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029628; x=1798634428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EhOiM/eYJS+Ry7etaX6w732q8jgS8kR2oWTsl7PlZc=;
        b=qeCmsAGiwCQa5pW2joOSM2ReUZrjBOU8YR3Q6RdrOSDc63Ius9RB1f6zDNd9mkc2PM
         Az3HEiKiX1ZarXoeij0veZkW2UeP2akthX2E41I9MQj5drr4WQ8kiUKcNwWey3KrKmDk
         xMblfx8ODmARU8ihhxKPZSShI5a4QFFDRbgNh1B45N2Yna5LiT8rRynIIqxnsfOV1zFs
         iKvG/yNskfId04aC/nIPcYWmsGeJcF9kedJT6Alu7tlZhMEaGSOkKIEthAd4Jq2rLD+F
         q9hwefXDI8gipF+bF2egZpr4ncl2/pT/zu3RNmASA3bCi75b/dHS86rWtCan5IKZzW/z
         h8xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029628; x=1798634428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EhOiM/eYJS+Ry7etaX6w732q8jgS8kR2oWTsl7PlZc=;
        b=fwI7UGKq0g3gY/Ba5UCvbo/DzjHXSstLS9/iOmRdR6tjbbKHwWEdxjqW00xHEH1oqx
         KXuArJdwSyWTL3cnojVb7c4YW5C9zrYgVeURC6OroBa4SbwS8tJYvRudkbvYgrTjuHTq
         R38wLgyZl2/a/Zh8n5R1oInqKJ8doq2cZ7Q5GCw8MmVsjgSQv09I8cj0CNr30dmaYFjg
         sKaJn/KLXI0n/s0d7+h2PKBb8ZlUYeg5EIPEluJMg+/71MM4bQJrOxar993zFeHHu2TS
         ZjkTasFhD9mq288suZBmrxNtf6qEA5cW8vsFhVC+2mWW2ZE9JasiKd93EsmVvGJPXmGg
         3oPg==
X-Gm-Message-State: AB4q+uGK1nlWhES3ZHfa5OjFzdklDSdzvCSxZ87JPXp0LfZRYj7+I8eB
	UL5skeBZ6XAvVh2tXbHURGyVJ01cbB2bEvpzhg6RzasF7l7AXVrTy+jc/J8N2YSG
X-Gm-Gg: AZFdTZdvHhbl/EFDyY+E8znw0JfOWJ8sOaVNEkMNBNi4ZoMhE9irJQAa6BeoG7rW4gt
	xmnOUNxoWDXIDWszJu3Jhg2EDhKawEH36df4dTZ7E/E9O0/SahklvlZepvERm7rZWUSqbVeFVrB
	xtoIXoOCSpMRDOCXpEKAliwP86/jbytmzs7KmlBabg0QRbh9QZJCJvDccZX8JI0UFj5ZbNfL2oB
	ZAP2mOyQ692JPJFxFVlCsGdDQ76mqTnwCDKhnu9+H/WPftx+JvVGZywtNM+Ut3PJME34T6UUUI0
	WI7UoECiKTVXuviIHkz4ngjQy/b3xXUGRkuRpueQmskMNyF9cRvVxZZo4MOe9cijCpqYS2MD8jw
	FAxyFv5BEiGA30PTAB5siN9c4vba16iHfBnCJJ0LcHPeLsm7quQ+od/pfXjapEIXRV30nBH8UnB
	/5kdzX0X7yRkGA/vxIdupXAoXIAld9FcJDeZi+1GBLCo9wUIkb/PDRyJW3cuntfocn03y11n58F
	Xx/wds3ljz1tzHWuHCe3Q+HrpE/wDTmIkMi+wsfpiND4ER07K7aSA8v1woa/E34VPgSNq9sSrdT
	uMrvNbYUfWW2kGIwNmZIcMfWBE8LEfM+dEDX+O0DYQ9K6LL6HQwZSw2DtNyhJPq734prgFk7s/Q
	=
X-Received: by 2002:a5d:5e91:0:b0:4f1:44bf:fa90 with SMTP id ffacd0b85a97d-4f144bffc83mr3060585f8f.3.1798029627774;
        Wed, 23 Dec 2026 04:40:27 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3bc:c900:ec0f:ed9a:49d5:69e7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm5732930f8f.0.2026.12.23.04.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:40:27 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 1/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Wed, 23 Dec 2026 13:40:15 +0100
Message-ID: <20261223124020.355308-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223124020.355308-1-rolandschober1968@gmail.com>
References: <20261223124020.355308-1-rolandschober1968@gmail.com>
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

The controller answers LE Remove Advertising Set and LE Clear Advertising
Sets with Command Disallowed while periodic advertising is enabled on
a set (Core specification, Vol 4, Part E, 7.8.59 and 7.8.60). Both are
sent without disabling periodic advertising first.

A BIG is the one user of periodic advertising so far. Its own removal
disables periodic advertising, but powering the controller off does not:
hci_power_off_sync() clears the advertising sets before the connections
are terminated, so with a BIG running the command fails and the power
off with it:

  Bluetooth: hci0: Opcode 0x203d failed: -16

  # btmgmt power off
  Set Powered for hci0 failed with status 0x0a (Busy)

The BlueZ emulator accepts both commands in that state, which is why no
tester shows it. With the emulator following the specification [1] the
BAP broadcast cases of test-functional fail, as the controller is power
cycled between two cases.

Disable periodic advertising in the removal itself, for one set in
hci_remove_ext_adv_instance_sync() and for all of them before LE Clear
Advertising Sets. It is disabled before the set, as
hci_cc_le_set_per_adv_enable() expects: the set still counts as enabled
when it checks for other trains before clearing HCI_LE_PER_ADV.

[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_sync.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..c7742d03f3e2 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2263,6 +2263,14 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	if (!ext_adv_capable(hdev))
 		return 0;
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled. It goes first, so the set is still
+	 * counted as enabled when HCI_LE_PER_ADV is updated.
+	 */
+	err = hci_disable_per_advertising_sync(hdev, instance);
+	if (err)
+		return err;
+
 	err = hci_disable_ext_adv_instance_sync(hdev, instance);
 	if (err)
 		return err;
@@ -2396,6 +2404,32 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* The controller refuses to clear the advertising sets while one of them has
+ * periodic advertising enabled.
+ */
+static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 instances[U8_MAX];
+	struct adv_info *adv;
+	u8 i, n = 0;
+	int err;
+
+	hci_dev_lock(hdev);
+	list_for_each_entry(adv, &hdev->adv_instances, list) {
+		if (adv->periodic_enabled && n < ARRAY_SIZE(instances))
+			instances[n++] = adv->instance;
+	}
+	hci_dev_unlock(hdev);
+
+	for (i = 0; i < n; i++) {
+		err = hci_disable_per_advertising_sync(hdev, instances[i]);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 {
 	int err;
@@ -2408,6 +2442,10 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
 	if (err)
 		return err;
 
+	err = hci_disable_per_advertising_all_sync(hdev);
+	if (err)
+		return err;
+
 	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_CLEAR_ADV_SETS,
 					0, NULL, 0, HCI_CMD_TIMEOUT, sk);
 }
-- 
2.47.3

