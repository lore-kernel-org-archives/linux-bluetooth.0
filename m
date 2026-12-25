Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200948;
	b=CcUUbjg9/LJWp2P4boVUy1S2ZeQphuFOX1wj6c/2+wzboEV97nrK6CLagBCWHY8/lRBh
	 iZGdzDaRA/3O4yyhn+rK7rljfBBNw5ruASd2fAJseHAwR4x1mfUB+C12Yfi3iYnB2owOc
	 +w4yczX+GCuRItr3PWpkYs4n3K+ZxR50e6X8vO7OsRqt7KWn/FbAUBIxXODs+NYmMnlkg
	 nKRBly7n6joysfK2UrUuWx5KkJ6IZG8RKT4PkXxC8lgpt1d0A82CxPab/lmZ0J5wYlhcw
	 tpX6lGP7Ru/XMD3/sDipMisz7EeNtk8xPyU3uw87Svkfv2iZi15KneuxkxiQ7yG/IsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zk3r06qMkqtWbIuagb8AcrZ+sTDbBKxfynWEkCC8zak=;
	b=MESURfBRbRNmTi16GDlwuJp2xZ8QnYAi1L81h0xEnj+bsTepWMa6h9trc2tuosWtyCjD
	 aS4josint482ctIU/Sy+2eq52Vrs7XT4A6ri9M1F+dP6vfiriXUKYZEWbmnKBtdNJy1or
	 ND4qKSt6bnM9MTRDf7hBYQX9c3Rp4g/ho71xQh6TmB8uTJvJDSfM6va03MAiFpFFGT6OD
	 Y1vj6RWtEw2OXM+UnR8gL/dT2cdxMXZuZ+c06VoYe7BX2NhHxqJCqCUYKFRCNqJMNWEnZ
	 nHc24kS+ImtiDbPoftNrHVCHmQM97GuBS5iNTAJXyO3Lm3JTaXiloGVfkzUfZ91KLqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MV6jJ+Vv;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA78606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 12:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MV6jJ+Vv
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso357031f8f.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 04:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798200946; x=1798805746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zk3r06qMkqtWbIuagb8AcrZ+sTDbBKxfynWEkCC8zak=;
        b=MV6jJ+VvQWoh9D+JeyEBfEL+lsqYofIPezf2oES18skJu/TpBnEPRF6fH8HgTvspBR
         /QUgJoT54/EYw+GBIpxTl8rMxVD17CeqMr8hYUhcSV55IDE2jCxevpk2kLwqgjgA4G3r
         AQtm2YgNmV9xUzIzmvFcVym/HssM7n3+AxAkn+ytBah+LYRiskTOc+yTRo6um44FeZYV
         0K6gHh27thkWItJ3vL6RYCZ0duQRtZO86ukBz9fBavRr3SNJSgXpuslDIKQ24fblO3bP
         enguTp6iz3Ov3ChC4A8kuZDI3RVZeNoL7DsQQerGI6I+4fAT11TkCyl/GMhqt5rx7VHP
         /JWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798200946; x=1798805746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk3r06qMkqtWbIuagb8AcrZ+sTDbBKxfynWEkCC8zak=;
        b=h73W4HpluGL3FgENeZl/wHKDZ5/KJnTzBmzLi2l0uHa2hP6oUqLxYfznAB4jS56+JY
         ES5tA6MDF4WUoY+RTxhV/0I5L4Cv7hffGU8ii+IEsfNONY4UGAbHF7mlCKjIKyB8y5Qy
         un5ef7vTUhGbC4+PCD+mBqFBxd1wzRlT0f7CXvoNmppM/gGkJGIZ4GPUsuJeSCKvvcrC
         lNhbq50YXws7yPMsK0PUfSyaXVjOTi2eXhOMod7M2cntc0uI+NPoM85d+wkIr/QLTJSm
         8KZdPyp5xBoXwdiIuyLO5FiFxiyZfvEYGuTYtBrlEu81pLdnLvqOKRkqw72k9rLzZ1SZ
         5xyg==
X-Gm-Message-State: AB4q+uEAuGUmzRFilTRsrWNFsRCKrAeCahPBMA+gj2eF8x2vILIllFM2
	dzU+TGxDkW8hS2GgG8350OKWyq0W+28/OEUFiTijWdldnO/N9ZplQ9CAx2G1ubAs
X-Gm-Gg: AZFdTZeN8vrhV3WJctN6h0NAC9HJXYlmqx0zQwI6kwq2mSY3SiyZ4ilGzjQylrR5+46
	jXpIuim2CgH2zaUSwkGjNvD70qNeyNNw8u9QgOyEnCVSpcASI32cgXsfsP0jf4PhpOOt7FdTFZE
	Bbjob+eb/rLmYW5QrRoASXP0jiCWZV+iO+DaI2E+2roQwy8Y9tP0ZkRnXO73Ncwit8a3Nwnztc8
	pY1h5pTQ1z0QGThe0hLHDO4/AzP4DW7j0uzqI9mkRaeLFJVVoMMN3MKmXirevL8lsTG+hHCXh5K
	DuYBE48gTKCegCNIDeLZpemcEZll6fOjVw79pf4n+Tcg/xJnJyB83brvipjCCgf7v3CSOX1jaq1
	Qbh8wU+7LytHnZjxfkoSy2zYst8oUbzDJWnfFTxBOjb0pWEPt7jB/XAcxMdaXGBkK71BVA4VQCp
	FZy+mDxNrQ/982DaGcs4x0AYmQYQOu0sMHCVDuWMS2NNKNrWoOxAV3o1ZGJx3wCRKwJJLTknDjr
	4rr2LxzGHxa3kRFe9wa9N6D8DhWynDidcv8SsRChq/GFgycanE1COcQaU/pqRXW6bFjwuyuYe6r
	9pe0hUqfo3rCNPyLuVLj8hzRl47CKNxEBCTZnrUD5DnYl0u6Ce0lVd5OwTywHdtBs9rNhre2ZwM
	=
X-Received: by 2002:a5d:5d85:0:b0:4f1:566d:e6cc with SMTP id ffacd0b85a97d-4f1566de76fmr4329154f8f.1.1798200946261;
        Fri, 25 Dec 2026 04:15:46 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b3a3:5600:2d9e:cf0d:4543:2d54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm38907580f8f.58.2026.12.25.04.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:15:46 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v3 1/7] Bluetooth: hci_sync: Disable PA before removing an advertising set
Date: Fri, 25 Dec 2026 13:15:27 +0100
Message-ID: <20261225121533.2049115-2-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225121533.2049115-1-rolandschober1968@gmail.com>
References: <20261225121533.2049115-1-rolandschober1968@gmail.com>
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

Disable periodic advertising in the removal itself: for one set in
hci_remove_ext_adv_instance_sync(), before the set, as
hci_cc_le_set_per_adv_enable() expects, since the set still counts as
enabled when it checks for other trains before clearing HCI_LE_PER_ADV;
and for all sets before LE Clear Advertising Sets.

A BIG may use instance 0x00 (bis 0 in BT_ISO_QOS), which has no
adv_info: nothing knew that its periodic advertising was enabled, so
neither the end of the BIG, whose set then stays, nor the power off
disabled it. HCI_LE_PER_ADV_0 keeps that state, as HCI_LE_ADV_0 keeps
the state of the advertising on set 0x00, and is cleared with the other
volatile flags at close and reset.

[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 include/net/bluetooth/hci.h      |  1 +
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_sync.c         | 69 ++++++++++++++++++++++++++++++--
 3 files changed, 67 insertions(+), 4 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index a189f264ddfe..89881285fccc 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -458,6 +458,7 @@ enum {
 	HCI_LE_ADV,
 	HCI_LE_ADV_0,
 	HCI_LE_PER_ADV,
+	HCI_LE_PER_ADV_0,
 	HCI_LE_SCAN,
 	HCI_SSP_ENABLED,
 	HCI_SC_ENABLED,
diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index c3acafaaeb7f..c3ea666960e8 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -927,6 +927,7 @@ extern struct mutex hci_cb_list_lock;
 	do {								\
 		hci_dev_clear_flag((hdev), HCI_LE_SCAN);		\
 		hci_dev_clear_flag((hdev), HCI_LE_ADV);			\
+		hci_dev_clear_flag((hdev), HCI_LE_PER_ADV_0);		\
 		hci_dev_clear_flag((hdev), HCI_LL_RPA_RESOLUTION);	\
 		hci_dev_clear_flag((hdev), HCI_PERIODIC_INQ);		\
 		hci_dev_clear_flag((hdev), HCI_QUALITY_REPORT);		\
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 1213df28abd8..8aa59e8a0338 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1830,10 +1830,16 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 	u8 handle = instance;
 	int err;
 
-	/* If periodic advertising already disabled there is nothing to do. */
+	/* If periodic advertising already disabled there is nothing to do.
+	 * Instance 0x00, which a BIG may use, has no adv_info: a flag keeps
+	 * its state, as HCI_LE_ADV_0 does for its advertising.
+	 */
 	hci_dev_lock(hdev);
 	adv = hci_find_adv_instance(hdev, instance);
-	enabled = adv && adv->periodic_enabled;
+	if (instance)
+		enabled = adv && adv->periodic_enabled;
+	else
+		enabled = hci_dev_test_flag(hdev, HCI_LE_PER_ADV_0);
 	if (adv)
 		handle = adv->handle;
 	hci_dev_unlock(hdev);
@@ -1847,9 +1853,15 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 
 	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
 				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
-	if (err || handle == instance)
+	if (err)
 		return err;
 
+	if (!instance)
+		hci_dev_clear_flag(hdev, HCI_LE_PER_ADV_0);
+
+	if (handle == instance)
+		return 0;
+
 	/* Handle 0 is shared with global advertising, so the completion
 	 * cannot identify the software instance from the command alone.
 	 */
@@ -1957,9 +1969,16 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 
 	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
 				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
-	if (err || handle == instance)
+	if (err)
 		return err;
 
+	/* See hci_disable_per_advertising_sync() */
+	if (!instance)
+		hci_dev_set_flag(hdev, HCI_LE_PER_ADV_0);
+
+	if (handle == instance)
+		return 0;
+
 	/* Handle 0 is shared with global advertising, so the completion
 	 * cannot identify the software instance from the command alone.
 	 */
@@ -2263,6 +2282,14 @@ int hci_remove_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance,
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
@@ -2396,6 +2423,36 @@ int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
 	return hci_start_adv_sync(hdev, instance);
 }
 
+/* The controller refuses to clear the advertising sets while one of them has
+ * periodic advertising enabled, also set 0x00 for a BIG on instance 0x00.
+ */
+static int hci_disable_per_advertising_all_sync(struct hci_dev *hdev)
+{
+	u8 instances[U8_MAX];
+	struct adv_info *adv;
+	u8 i, n = 0;
+	int err;
+
+	err = hci_disable_per_advertising_sync(hdev, 0x00);
+	if (err)
+		return err;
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
@@ -2408,6 +2465,10 @@ static int hci_clear_adv_sets_sync(struct hci_dev *hdev, struct sock *sk)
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

