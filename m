Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275272;
	b=LhFf7WjwQJwA0zHnYvHLO2XWXnoyyQf1ONCJ4CReIaY/8OiCrDcULUToLxP1qyyf8ojr
	 jak1hTtViRR4cBSzkIlonNxrlGxj+xgAUks8JY1v16DhBx1SEO0qIPYRLaf7dexJrYDT2
	 DOKYD36/3oECwejO9BI+C6vWZO6Ezcwv7nYRCKX6r6/eWMSWeZAidjkrwuZfBnq5CviIn
	 ymT3HxtdCDd8A4TpA8HWanpf7u8TDbOIWl0yC/Foyl1yHoihj+jUyPE43uw8ces3lLTro
	 0vJ20SJ0hlotUEPZZoHR7xGsQ4Kgjf7XshmzA3AYH/MIEhLQcoySVlKKCLn6ALy56rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=38YRjuOXCr0PvB05XaYj0UEdHKOWZd6O3myzP16OclA=;
	b=glKijNMCSgyFswk2hC9+gJDeoK9SzGWfVObQLb2lZUkI/eZOqqlimODOeuitQOuDBsCd
	 XPyofNdk4zeMMqEtqVhrxu+JDqcWR+ybby9xo4yRtsaNrizTUI4jXuMH2Gdyq2Vcvu8AX
	 K4cLd3acRR6F2RwYfsmr6LNXdoB+J3DbQe5MEwcXeLJCGe0ikEfQDhnkl/qhfkuh6WcD2
	 uIswT7tXIKRGnr+KCxXb6wFJFxlBQYzi698h8BUS/TBVqwWSCX8yAVzZGfOFdcThrySRh
	 cJaixe2bb01ZP0WyVGZUMAvaISH7bnupQBfq0pNaQvaOEqbexR12DnPCiYA8RRywuow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKrY5qXS;
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0597B606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0597B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKrY5qXS
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso1015432241.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275271; x=1797880071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=38YRjuOXCr0PvB05XaYj0UEdHKOWZd6O3myzP16OclA=;
        b=UKrY5qXSfhkym0yQEofujVTYQ9nRlge8v6V+hji7FxXPRxci0+l+8bKuhy1h8ZfOv9
         vAOBic07dsKs6vtc74H1iMTR5ediYacEMgHgs+c9FV+Blu5MPi43UeTFU2j15AGCPVLt
         1Ojv6dB3WitzOsgWIPf742FH7uSft3l5LqbvlBRejr/1rjIOhUVH50sw+Qz2SqDhaJtB
         BkSoFGO6TG0wGA2uJsnU1p4JYRyzeEwL2fOdcGOpQKom/P08di8BSmjxPLIAUbJT14Cv
         4cCmwd70NMJnzoyp7TFppItUZ9x5VjegdmhW1+JhSsDXioNvWD4Jg59kF8OiXlplmcah
         xpbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275271; x=1797880071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=38YRjuOXCr0PvB05XaYj0UEdHKOWZd6O3myzP16OclA=;
        b=ZdlyXg5AsotcLIKcE4k8IHj0+oDPsMwUgCfQ4TvMnAsPeEjKi31ekuyVkqv9O1yVYL
         VlqSe0YcaPBItGFI09VEJysTMT49bSCgH3U8/rvOrJNBhDkka3qv0ROAbhPTJIrI6il2
         nRdxhTs5OEgbTTEtXTpP13qWrw/g0T+3urd++KOjxfCyBwjRa5M6n1uFrbAZJHdYXfW4
         7JGrEb83bmvkApD0Tgbf6SREv40BJfqrl3ajVT7bcdgPyopNTs+ZQqZySZW2VvHoWbVk
         R0om7DMVl2Ez6gv5284vg9jP6rzoxvthgivkA7b6w6fAL0XaGmo7rD5dg5iHOQ3WX53Y
         mYqA==
X-Gm-Message-State: AB4q+uGK+6sqdsyfMrKEG21WHwtxj9GCBY2ahE4qOfe4BevrnioEtVAU
	ruvc3/8WD5rmwGxU7GsvEoYUZPWcatlLieOVVFIQtwGjPC20F7YNdGLiTXO4UuTG
X-Gm-Gg: AZFdTZeoEPLiKul2XYy8mfNTT+c726SOEqThd4PVZgZ7jYfIpLcuuJQp4QMgROKFI3p
	54FPQNOSTLLO8xblySaW4Ls3+lZSdbkxGbsJE+D6p56AZYZTPiLfsY6utjXP4lRGkH004OerQ/Z
	smU6+tRUQck3c9cH8HoHBEwQe78kgrUP1LTSAH0vKDEnFDgdDJsQBU2EdMpl5jnwJVpDfSiSJHO
	AF7xE09ycAmBrpA5Mr7kpd+1XNp9LGBLycn9Bhq5ltrtWScAlDCA/FPRVsJoFm3+VnUC8+2Tfqj
	XheeXn//oXGnwzESXld8KNKl9j7W8srMv8dwwS9g/hkgi8A9+d+X1+ueo4DauTREqqQEOwkji9t
	fhzBl1pVDPVrjVH7KTFnIZJ0OjPN1IvmSX3VjeBMKsckUB4SUZNOEekiPPITK0eaR0O9DtfJCPe
	sNwPd0lhMtTH/obXk2aaX+bUP0EZwKO18dulDIS/IA9fWTMCTycDJi5mKQbzZOGBr5SB/nHlr5x
	kzoReOnnMBppiH26003p5VWWZES38hhoZkHvpdunM7bZVu7zd6jhkULHIPXIKuiWICYIdc1fsFL
	IOi7TZc+mgXUHlC08xtufhrUlT31rNGl30qWdLNcc2gjbIJxvwzWfpYaCG0CuYRoG52HRemgOY/
	+A9UP8pvO9LZgXRInhiIYRks9kD2DpsayXO+X7pbXev4yctRaOzx9HnU=
X-Received: by 2002:a05:6102:f9e:b0:7db:7f3f:4376 with SMTP id ada2fe7eead31-7db8e17caaemr2981384137.32.1797275270724;
        Mon, 14 Dec 2026 11:07:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1477a5fbesm2260597241.1.2026.12.14.11.07.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:07:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v14 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Mon, 14 Dec 2026 14:07:38 -0500
Message-ID: <20261214190740.1155224-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214190740.1155224-1-luiz.dentz@gmail.com>
References: <20261214190740.1155224-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

discov_off() queues set_discoverable_sync() with no pending command,
which since the commit below fails the mgmt_pending_listed() check and
returns -ECANCELED. HCI_DISCOVERABLE is cleared and New Settings is
emitted, but Write Scan Enable is never sent, so the controller keeps
Inquiry Scan enabled and remains discoverable once the timeout expires.

Queue a dedicated callback that needs no pending command. Skip the
update if the controller has powered off and defer it until resume
if suspended. Apply the new advertising data before resuming advertising
and reconfigure the address in limited privacy mode so the controller
does not keep using its identity address after the timeout.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_sync.c         | 25 +++++++++++++++++++++----
 net/bluetooth/mgmt.c             | 16 ++++++++++++++--
 3 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index a5a759e8f257..eee49aa1f93c 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -562,6 +562,7 @@ struct hci_dev {
 	enum suspended_state	suspend_state;
 	bool			scanning_paused;
 	bool			suspended;
+	bool			discov_update_pending;
 	u8			wake_reason;
 	bdaddr_t		wake_addr;
 	u8			wake_addr_type;
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..5c2b508fddc6 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3049,8 +3049,16 @@ static int hci_resume_advertising_sync(struct hci_dev *hdev)
 		/* If current advertising instance is set to instance 0x00
 		 * then we need to re-enable it.
 		 */
-		if (hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0))
-			err = hci_enable_ext_advertising_sync(hdev, 0x00);
+		if (hci_dev_test_and_clear_flag(hdev, HCI_LE_ADV_0)) {
+			/* Limited privacy may require a different address
+			 * if discoverability changed while paused.
+			 */
+			if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY))
+				err = hci_start_ext_adv_sync(hdev, 0x00);
+			else
+				err = hci_enable_ext_advertising_sync(hdev,
+								      0x00);
+		}
 	} else if (hdev->cur_adv_instance) {
 		/* Schedule for most recent instance to be restarted and begin
 		 * the software rotation loop
@@ -6882,9 +6890,12 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
 			return err;
 
 		/* Discoverable mode affects the local advertising
-		 * address in limited privacy mode.
+		 * address in limited privacy mode, unless advertising is
+		 * paused, e.g. while suspended, as it is then restarted
+		 * when resumed.
 		 */
-		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY)) {
+		if (hci_dev_test_flag(hdev, HCI_LIMITED_PRIVACY) &&
+		    !hdev->advertising_paused) {
 			if (ext_adv_capable(hdev))
 				err = hci_start_ext_adv_sync(hdev, 0x00);
 			else
@@ -7396,6 +7407,12 @@ int hci_resume_sync(struct hci_dev *hdev)
 	/* Resume monitor filters */
 	hci_resume_monitor_sync(hdev);
 
+	/* Apply a discoverable timeout before enabling advertising. */
+	if (hdev->discov_update_pending) {
+		hdev->discov_update_pending = false;
+		hci_update_discoverable_sync(hdev);
+	}
+
 	/* Resume other advertisements */
 	hci_resume_advertising_sync(hdev);
 
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..a956ccd8d938 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,19 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	/* The controller may have been powered off meanwhile */
+	if (!hdev_is_powered(hdev))
+		return 0;
+
+	if (hdev->suspended) {
+		hdev->discov_update_pending = true;
+		return 0;
+	}
+
+	return hci_update_discoverable_sync(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1078,7 +1090,7 @@ static void discov_off(struct work_struct *work)
 	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 	hdev->discov_timeout = 0;
 
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
+	hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
 
 	mgmt_new_settings(hdev);
 
-- 
2.56.1

