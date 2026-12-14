Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272094;
	b=t4czQ7U85ipPNbzbV8RYoICDA4aeT0qhf/rxHQTfSL3cAtExCPvlTLmE2DdPrKjbNt7S
	 sIwKzBID9GZ0uEiQXfDT7rL6oNR9A1kYQlHoDCXZQRTLbVwtDsqhKdgX8CY1T1tVXMhcT
	 HX5SGIfoype5UCH0/fnXfx2imdUe6m8gnppX962Qmy1NZZjwyQNplQV+PV+CTuEV1nyXs
	 RGfuh5tAtjZuUKmr7ICX7fnfOjbKCXHWATo3sfpTgjJTkGNgWJ/awDzlgNv+D7r3ufPGI
	 7OA8QG7hyKdraA5B2WRnVbW/BVmP882FQnJxkHLXB4W6jJsTKgttxEQE/hxCrRrkjAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=As2ZknCPKXo6KU0yYvqslARpYuaJbrhuhrHXPR5kBkE=;
	b=QRB2ZLAQo5xBboHUmOJkS+7L3V6qFQHMTIJa4s2VG6rU049d1sBTQLOybMH8pgiTrTWl
	 KIYo8KifP7WuKojw9X028aZLrsNGwGh1U/FjAX9HlLqmMztM5io2qvEqI66F61B3Pzz/e
	 SXuL3gmU2Kp9QMP4oL8DH+gkrxyq15wu+PqpIqYKqW1DsNbw4+F3kCQumjGmoH+sIHo50
	 Yh3heTpbaK8cxc7i6HbraTwPJFWIWtrRlIxYUjWqZljtopMOHcmLvmAa2tFc+rrXs/tX7
	 hWdIAIaCyYsrXxjP7EafD/5bru48dS2NAdF4CxobXYnUCmzRAfoH1bn+wInnpG2Xk8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tETa7pzV;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9C5606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 18:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tETa7pzV
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so1377766e0c.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 10:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272093; x=1797876893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=As2ZknCPKXo6KU0yYvqslARpYuaJbrhuhrHXPR5kBkE=;
        b=tETa7pzVEPZJqxgQ1VrqOD1A/QZf4PuBa5PpXOYQqab6cgQwGQSPQQREO1rXud389Q
         NviLY7T3eb6DaKqgS1Ln+eiOTyoW0yHMtLTSGwSVkDwDKXvQNy+B+TeoC0VBZvs/FSN2
         jDIO77HZRrg+EV0wIeZyazfV4W64KHz8mRnkJvKXwiS19zGiAWMFP1EL3mXtGBHjTjqu
         tlICMxQqzmEIm8PbkQ7EgRengtEerlYVpDJEIzSdCykbgES0qWfnzkcWOu/NCFHDLWbn
         Jzmiyt0LF6snuKkQyC6GLapI6X/dGHwHiNe4O/VrIfFicTCvr6P5YJ7Ub7/ZZ7Ru3MN2
         uBew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272093; x=1797876893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=As2ZknCPKXo6KU0yYvqslARpYuaJbrhuhrHXPR5kBkE=;
        b=zUojTMM74Dtm8rM0vLjB18VQUoE833y2sFwx/OSCczIAF83FWWUkErZQJljltX8Dlq
         7PEtHjS3pMfq3YvdImIMnghyd3WHKfe66ys1CCXK6u3kS2itsfCfrrv+lcxkUX4UrkKa
         hN2bfXKfp7JEECbf+xkJLGbtPX2GMgIxHxQXP2aksenMl2ANwMRcfR+S6DgyvdiyTVaD
         weTT5HlkfPSRsfZDYMVloB16bAPGcLp9IrStksbTnVNd9SYYKNf7fGNQSEIrNpFI9Otl
         gy62dOenqU0lqBqaHcqIKj+bu58GDQkbYy/2ag9RpKNtJQOT/GgiXCGkyiTncXBVpRZk
         yDyg==
X-Gm-Message-State: AB4q+uGfFn9yFCyOez98AnJz6I/72zUmju2MVUBtOGYBPfkBCNmJcV36
	KMc46bhi1F4IqW+0zG/IHU51gL5FNyQymEEDXcouCqxMI+V8Wzr1CCYQ9lC8EOZ4
X-Gm-Gg: AZFdTZc8EfA+Sxy/58Go+GaihpdUv88V9kqIvwtNEDjkmEdwrugaqHw2yvXeDdRmqNd
	dGDfPPEN2KNsc4ciGoZBIObvV6iiI6y0xg/fQTIlczXRv5q7W3MVItaP1kVD1oRohN405ZqZUaC
	A6sNgWw8//ncGxXQEpNPlq1npA71fhOfYKlNqOfPJvcZTy7f/aKWfOHilr63FAlLuw7kCKy0fSt
	R1tzHlNYVlkbKxaWRUPnPHvrcd9jgLKhU/m1dFmGxu0DBLYJXPFGom1+Hg9PgSym2A10qk0ROi7
	qPtNIcbnZFbzRMfvZLh/LFEY1anvhfItKsEhb+nGY6q5/porxnA4TFvCGXFSOPcHNn87yDd+S9l
	VgAuBXZKR2N4FJA4CLazMq7QlOH+izGjDtcHfnYY1z5QK4GIW3XydByb19DAukvyRCUMFPMf9CG
	QrnYiimNkkexrA/+hqrEsAR+vYIewqONLEoFLy4Fix0z9cniTTn7iagEHZUGc2sgbmrVN0uUcjj
	sdwLmYTG0y7H+KvNBvLo+RJYDHLk7QVbY3q0k/r9POqA2rmKc06oZYmsBda9Kag7ZeJ4jHt/Kcv
	xX3EGMAykD19zh3m5ZzU5Y0/bBYIUOpvTCeX6L3I/PPiTeWMy2bFlX+f2jggOAX5W0OpQtVAp8d
	phtesWY1mtttJYKWm7xpitLo+A5raSWvfnlX4ipnRMq9HgP3I5PmR3j8=
X-Received: by 2002:a05:6123:2c5:b0:5f0:4195:1677 with SMTP id 71dfb90a1353d-5f180228e7emr3421520e0c.16.1797272093328;
        Mon, 14 Dec 2026 10:14:53 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df5502esm2062276e0c.11.2026.12.14.10.14.52
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:14:52 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v13 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Mon, 14 Dec 2026 13:14:40 -0500
Message-ID: <20261214181442.1117052-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214181442.1117052-1-luiz.dentz@gmail.com>
References: <20261214181442.1117052-1-luiz.dentz@gmail.com>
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

Queue a dedicated callback which updates the discoverable state without
depending on a pending command, unless the controller was powered off
meanwhile, and don't restart advertising for the limited privacy address
while it is paused, e.g. while suspended, as resuming restarts it.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_sync.c |  7 +++++--
 net/bluetooth/mgmt.c     | 11 +++++++++--
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e44713..e9a02359ecf1 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -6882,9 +6882,12 @@ int hci_update_discoverable_sync(struct hci_dev *hdev)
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
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..0bf9c923c64b 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1058,7 +1058,14 @@ static void rpa_expired(struct work_struct *work)
 	hci_cmd_sync_queue(hdev, rpa_expired_sync, NULL, NULL);
 }
 
-static int set_discoverable_sync(struct hci_dev *hdev, void *data);
+static int discov_off_sync(struct hci_dev *hdev, void *data)
+{
+	/* The controller may have been powered off meanwhile */
+	if (!hdev_is_powered(hdev))
+		return 0;
+
+	return hci_update_discoverable_sync(hdev);
+}
 
 static void discov_off(struct work_struct *work)
 {
@@ -1078,7 +1085,7 @@ static void discov_off(struct work_struct *work)
 	hci_dev_clear_flag(hdev, HCI_DISCOVERABLE);
 	hdev->discov_timeout = 0;
 
-	hci_cmd_sync_queue(hdev, set_discoverable_sync, NULL, NULL);
+	hci_cmd_sync_queue(hdev, discov_off_sync, NULL, NULL);
 
 	mgmt_new_settings(hdev);
 
-- 
2.56.1

