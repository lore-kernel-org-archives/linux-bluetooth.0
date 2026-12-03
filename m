Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336063;
	b=bv7GJy2zHQC8z/Z61YG/BV3h2H2MR3JTqHUVy1aIosqznkx6QeEmm4wUZqhQxX7k6ckJ
	 itvedOyh82cPU0OPi5F1qNu6nx7364HQgWPWJSZhYsc0RQAR/mh5ddm1Uz2BNFKUEBXws
	 LKSAZZfid4SPmqeV5+6mMbyo1tr+gfkeW3UDEcvMSnCkyrqIYO+kz8xNuQgFiWNqk6qqW
	 vrN0nyCQJdGufV6oe4GxnlxQAJm+E2+GpohHrF2zxuiT84gjnGcMDIDxoHJ0n2SX6Sr5v
	 CO0GFuQHTVyTBXcjzy9KHBdWqcJOlgYoCWMgrCpwxVrGNGY5uZSh1a6enadjEqtc1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gQTNEoET7FBI+JNfobzTUFTunZDTrnodC0gOBm0rmTg=;
	b=U5PPh+HLkXKD5BVaEEhdcC11MdWF9Eyy3M+DoFxu91Gfm0xGeSnCf7jzT4+x9fUnQBin
	 2EpGId4Kuw+gZER2mzRr55KeYQX0IH19UI5dmiUtlrdbaxXfgCItIJuNQS9la/ijTO1KJ
	 PuzdtUb1aZM55UqLwls2EhGWQYhV+yYrH1qTmH7yIR9ZBdOfithkeLVHfV+3ZtINT8isD
	 3fr1xvri5xy6MBSKhKlARLsKJw2iD3QrVfXYp3dVGI0rFEMgebipKc4WB0hXBf9cyywC7
	 uDqPWpYIqbxW2yHOgpyU7KD15RXkLgvrtaE68fBDhGPMRFG8CAnop9kO2Lw1yNion9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuiz9ju8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C6D606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 22:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuiz9ju8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so173705e9.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 14:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336062; x=1796940862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQTNEoET7FBI+JNfobzTUFTunZDTrnodC0gOBm0rmTg=;
        b=fuiz9ju82lMPEFzzCmkLulXhmR11f9ElTIPx3hGzZfHAUkYDDe1GKS/T7VIwBnmW0c
         w+XOd6rgJZ9cWGYwl6hdGwOIAV99DVuC7wLwsKB5EhrYr5tfjOMPrhyd/o0ilmsRCRh8
         QXShLZjmH++1URZCuvGpGaRDwZ62DnvEJfZtMR9jRNmYACCkXcrWqzvLfHpIIR9/qnai
         hP/uvc7CD3vRjUWYr/2VjN8SOQGh+l+xEPi2tuUWEq4Tlw+fG+9+o2lbknCug/aPwz/2
         iMd7T69rhonQE2Rzip8SIIlaJiKVHHRxodUC130/hNHv0UOGfozZubosAHzso9Rs1W1X
         bKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336062; x=1796940862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQTNEoET7FBI+JNfobzTUFTunZDTrnodC0gOBm0rmTg=;
        b=NkF0zyUgIy+hAc43sxdU7M7mJfs/FoBN2dRvPOPqELxtb/+a0139SyEzpcX2zv8MPT
         M/96De6PYsobdbpHnSWc64Gsi3hOJFprfLcNn4Zwbpn9QsqzNS5BMrMdjty+gY3PvAj1
         v3pfRzssNSRQyFMiFs3sE2MzpJK5Yd0sqESLd3XJRGLGVbL/DkvOEjeRKZG5mQ6H9rBK
         zltb0w4iIuA3N8y18PG+wGjdmDl5O7MCaZdDWiDC1EZkRp9HteBRymK4U2+vTwEvbmdX
         fLZR+mNeix9gUTs1ZBU3oDNGPBzQ5pzcRlyWu2B5WOMqy6uGDOGoXwKnAsyNY5bB5Dxt
         4zpg==
X-Gm-Message-State: APuU4Z9d/fiKpA0YCxehbtL+Pn6WUh2bc1rqYHbwba9MGuy1sgHaruL0
	jvq8BuTpPcdcM7B+XJJOIQZjhHHoviRkQVbpbq2cdAkr/GT9i6B2NlWN8CNcGl+5
X-Gm-Gg: AZFdTZdu9YNHjhc6rr2z5lCbgI2eFOng7PnHS+In9eGP7kL0fPOKb1R7/y3qvK5F/3z
	ayUpjKmxjsuaunCB0ewjDXEkIz1c7Tr0XkHy7fSiNx+Kxhb06ITgyByzmf/ePHZr/A6BbrpcjWT
	J0eUZOogP/rbfO1Mif/AiEOm+QdTH+CkpL0ZAHZWtKdF5ZAiHz5d+cNZMLtswgIlOiAOQhW5lfM
	5ne8RhW2ao4dES71b7JzyR7o2h1B8IrVh9HDl3zSfUH5Icnbnz9GAVYKkad5ybGyKGdCeGZ/X8D
	r4FdSKy0WuYAeW0HDiOyCCe5/7QvtnwfrZaHNE9Z2TtncK8Y7yexvD4fAMYvKpjaS31F93pzoPV
	I0IalVfI1HEBpOrVOPYcszc9oOppa3b3+gIRNAC8BJTkIt66i8xhR4ySfNM5FeLDaaNTtbjYVnA
	+/Vs5DQgHjAVvjgzOEqDP+WfHcmd6ibS65dG2A/aUxk9SAJhspg4Wwlvc7iUVSPZHGa0weStS78
	nCm65H/cEQMpg4JHEhnoJrnswf1XJm2B5hzyRaORqnJ2tcXRgV+IkjYRlueR2PxV9lxfYq7ABNM
	5djBON129/7gUOH6Sw6A1nvHhGhEva4LGWiI97M4afshL8iZ
X-Received: by 2002:a05:600d:864f:10b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bbeb8790aemr409245e9.2.1796336061916;
        Thu, 03 Dec 2026 14:14:21 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b39a:7900:a13b:fe74:8c9c:c788])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm117266225e9.14.2026.12.03.14.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:14:21 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v2 2/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Thu,  3 Dec 2026 23:14:01 +0100
Message-ID: <20261203221405.682222-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203221405.682222-1-rolandschober1968@gmail.com>
References: <20261203221405.682222-1-rolandschober1968@gmail.com>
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
Advertising Sets.

[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/hci_sync.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ee426ffeaa03..a1c723aad55e 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2263,6 +2263,13 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	if (err)
 		return err;
 
+	/* The controller refuses to remove an advertising set which has
+	 * periodic advertising enabled.
+	 */
+	err = hci_disable_per_advertising_sync(hdev, instance);
+	if (err)
+		return err;
+
 	if (instance) {
 		hci_dev_lock(hdev);
 
@@ -2392,6 +2399,32 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* The controller refuses to clear the advertising sets while one of them has
+ * periodic advertising enabled.
+ */
+static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 instances[HCI_MAX_ADV_INSTANCES];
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
@@ -2404,6 +2437,10 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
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

