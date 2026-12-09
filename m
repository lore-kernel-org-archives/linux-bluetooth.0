Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845169;
	b=Lob6K0E1HLreoq7HavgxoCCtaCPg4zSyq0zlyxmMAW2k+Z0edzF6VwOEiXRa1V2Mu2Rx
	 tmCQC6xMLvhvAL2RxzvPN0z3peOAGlaQJ7x1ERKbQ/CM3e87B0GsspfJTXJ271EXikLn0
	 +BgfwluVWXbLKGFr+zdnW8HU8aVximsGbsMzSTLPOXNzkA+wq/lKLv7fFCfmJrT9KSlYn
	 CbevRPAvKKIkKS/6HqjQJv9dPUuafu8mEEjCtDu8CzMlNKBSAquygjav7fpSee3jPNyOR
	 WGag/9A2UA8tqJvldnWAk5tC/OWJ/hBC+xjElkE5H56b9dz063hOkzVsVM25Hv7Gz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
	b=TIhJYsh7xpKuqho3JJMofnmq5hRpEnOyoRtftaEL3TA09U4hDUNhjhMra+PMxD3rPD7u
	 CtE80V6n+gBQs8gAhtPPyghbKZgIBscqJLzhWxC9DdbOnBUg/4QX2BEX9FD5eSygyJX9s
	 RBb05/M2lYBqSKWmyYng9mb4Vlj1XpJQV8O4T/+hpHwLR1Kq5a5M0PJoxRV1w83D+4p9P
	 ppqFcowH9kvOQvb+7dZOrxFXJ5ST2rjCxxV9Unmut5KzMMb/6cpA1i77uO7Lw2WiFrUq5
	 4cGvXL326ka0ZdNfuarrNHhuCkEx/ebtt/NLx0mJFrOoAakG4aCbYWBt9kPdLk2yvlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCeBdJKw;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF44606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF44606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCeBdJKw
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso1367375e9.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845167; x=1797449967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=mCeBdJKw5Wx3CVrIboUkWc5IoBoZTasafEgjz+F73mW39+kMqfhl/iTaB70j1InKzL
         Pgv2Cgp4p0pVf5gLkrGxCTKHHxc9M6NSMEZZU03UMKJK7WP7XaImJHzE23jhrdQhurxR
         J7BXnF/Bv1dPzcDAPHyIzS9cmHdhl8ksSa1WoHs/RFKW10YQE5JshiKouwZ3rPSOGrjR
         6u/9u28O8Dnw1DBSLi41TqbBeWV+rXQose+NM/ZIy1JeScleO32A4A9EGRu9QhMG62hn
         Tp4RyM3JNT2MkXGx+p84HwuG3s3V22cF+ZyoM3JOxp7p3mhyn1Flcj/L3GgjoxI2kzAX
         WCEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845167; x=1797449967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpE2Y9ALtDlXAJ+wzTBetL8lribNPcY9oeRTpuf5CXY=;
        b=laiHgdExvWwn53YXg8Vup3pauBlewzwpdiIu6kszR+b+XaM4Kwk+XoAKMAhDiSEUmp
         zrBt/pWaGPW58lZyUHeokGEoJV20WNuY7HLWbuzV58eSslt5JRTHXRS1WaXmlViPoMmB
         fR+rdSIhfoxRYNF7ZKx2Q+KB/0nnLSzStoDcZe0XRGGs1/dwtEPwbopafsDVG124D8gs
         kmQ1F07l9J21IOYNYIcjDrYatsgVCuSjhVPCkZR9eMW3bE1gO49pSoGwoDbxU/FZRQGK
         I8p7Bw9lAnbmOf5J7xVuQmtaGE9SWo0o9DYDk2sy2FRUO1Ti+qAUQKRE09GjsjVh1hmy
         O2xA==
X-Gm-Message-State: APuU4Z/tziB4PTnbzYK2Dxvn/Jsia5YzsuLl0qwSaFaY8/B6O1YM7YYP
	W4H+exbr37OV/CTfS9I/KXLFL+mOs+F0AOOrJFbg+q3zT+19Pm/gD9p0+WZufc20/aE=
X-Gm-Gg: AZFdTZeGoP4726MLXPdlk3N1yBNrQILukT0YxPcRMzwxOvYvDxq03OGS2ly+Z+iTNGu
	qjpefNHYv48/fyImnDKJitvX4L15/IxW446RGaq3heOnHmVZ/AVGAqM8M1AIIt3D/1JziV1U1pR
	zGP8NU6x5BxR1TOxdmogGZNKJG5dWLiowWubI7RKEn/zRLN4jcD1Yj84+pXHoHCRqVW9Saiqilv
	3DkVYdOSuXYgyJvhiJW1vp5Il6AnX7BRDk7vd4FpxOvEV/9aJ/lVgxb803fziMH1Ix5nea3lGaE
	izwEN8vbdYOjdIGJ0maSUHrkmSV9c0fsH1+Hjb9fwumTnymfdDlhiEcpdd/64MjbUU9+z2FnyJD
	jhGmHCthdn/jn0e6jPeqOrCwEUq6QfqxSYq4V4i4KzjWr2tfIWEhzCoBs+b7bq2wheW6k04QZcB
	asKV7unh25UrHqxEdicnB02xIpgp/9YeDiBvu2FPCkWTdRK4SPcHXHCCW+/wv8plohqUx2ONmrE
	KDsxId0D44tUB3SK3XXSi8CUao0CEP992zhxaQkXlwFsvLeX/LKO4xX4BYpz45zetCULab4xTfk
	vx78j3UauOx4bDjz8lbxRc+AzWZTws4VI7Yg5lCbPV9e0c341puhgH6FwXZNgPCVJT3Ysmc1XA=
	=
X-Received: by 2002:a05:600c:6c87:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bc11f003dfmr29939285e9.2.1796845167210;
        Wed, 09 Dec 2026 11:39:27 -0800 (PST)
Received: from localhost.localdomain (mail.stadtwerke-dachau.de. [37.156.81.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff53e7sm9740255e9.14.2026.12.09.11.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:39:26 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH v9 2/5] Bluetooth: MGMT: End an advertising command for its instance only
Date: Wed,  9 Dec 2026 20:39:05 +0100
Message-ID: <20261209193908.90002-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209193908.90002-1-rolandschober1968@gmail.com>
References: <20261209193908.90002-1-rolandschober1968@gmail.com>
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

add_adv_complete() ends Add Advertising and Add Extended Advertising
Data. It walks all advertising instances: on success it clears the
pending mark of each of them, and on failure it removes every pending
instance and sends Advertising Removed for it.

An instance is pending from Add Extended Advertising Parameters until
its Add Extended Advertising Data. A command for another instance
which completes in between takes the mark from it, or removes it
although none of its own commands failed, with an Advertising Removed
for an instance whose Advertising Added was never sent.

The commands run one by one in the cmd_sync queue and each has its own
completion, so handle the instance of the command only.

The periodic advertising commands which follow rely on the mark: a
periodic instance is not advertised before its data is set, and takes
its parameters only until then.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Roland Schober <rolandschober1968@gmail.com>
---
 net/bluetooth/mgmt.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e28ef..107d0b1c3dd2 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9230,32 +9230,31 @@ static bool adv_overridden_by_global(struct hci_dev *hdev,
 static void add_adv_complete(struct hci_dev *hdev, struct sock *sk, u8 instance,
 			     int err)
 {
-	struct adv_info *adv, *n;
+	struct adv_info *adv;
 
 	bt_dev_dbg(hdev, "err %d", err);
 
 	hci_dev_lock(hdev);
 
-	list_for_each_entry_safe(adv, n, &hdev->adv_instances, list) {
-		u8 instance;
-
-		if (!adv->pending)
-			continue;
-
-		if (!err) {
-			adv->pending = false;
-			continue;
-		}
+	/* Only the instance of the command: another one may be pending
+	 * between Add Extended Advertising Parameters and its data.
+	 */
+	adv = hci_find_adv_instance(hdev, instance);
+	if (!adv || !adv->pending)
+		goto unlock;
 
-		instance = adv->instance;
+	if (!err) {
+		adv->pending = false;
+		goto unlock;
+	}
 
-		if (hdev->cur_adv_instance == instance)
-			cancel_adv_timeout(hdev);
+	if (hdev->cur_adv_instance == instance)
+		cancel_adv_timeout(hdev);
 
-		hci_remove_adv_instance(hdev, instance);
-		mgmt_advertising_removed(sk, hdev, instance);
-	}
+	hci_remove_adv_instance(hdev, instance);
+	mgmt_advertising_removed(sk, hdev, instance);
 
+unlock:
 	hci_dev_unlock(hdev);
 }
 
-- 
2.47.3

