Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902846;
	b=PQaPiYhnjSB+snlPGMY4gTUFd5sE/pvy2SaVJkpaZYOZbYykAFJiJBHAF4SAlaJWOtGI
	 kpU2Ifi/1jLVqrBEAfX77vIBj0vEl74fAzPzIeV2wADeaqb+J0TgcUYgV+xdGKvr7yCCy
	 8seYJ1qjEoAUunFv/lBmXhJxr7+FfNb+sfKVNUQvVBm0Iaa4wuD3I/9NTCvgWzZctoi22
	 jYMgfNTX0J9Gv/+wo3GpyAZNhtthJaVu2c2SVnAL579I9DcxesGGsWcdaQMTzNLZS8NpG
	 lkz8YdHvcvmd6mw2FsoNKO1GnKEC6ms5gjOLD8ZgHrdA9Redvz6KyURpnJCkITejiDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=soVrZUr83UAl3EuIuy7LlnyjOkYuAfHkufvFom/M5D8=;
	b=muJ5gvc2nr7DNAKnq+EBR0NiwnQEe/mCYXUHy6grRyHu+RfuLJkHNSj5RVr19SOie9fh
	 6B4zJZiIdF/BH79qhxFDqRraaG3diu6WcdtK9xwk5FznlBCSsvo2QgCxJ2qlEwAOdeKvl
	 T/WW4A6E11xBvTMKniUxxAwdMYLx8mTU8ePKQRH0jey13TK0254ajqs0BPjAGTz4K1/4z
	 pzLGsFuygkczDHvSj+TjS4F6bBaa3g6oBbLQZx2iTRNAixGr6A1h0PBA3bXsN8utQHNts
	 cIJliqtDGE7WC97m0LOmL4Fvz7uBDXsHTzxO6hpBvP+KkDY3jz+XzJnwbrTfPNWyTjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=D6lJVSoz;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEBA606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 11:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=D6lJVSoz
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17481945e9.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 03:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796902844; x=1797507644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=soVrZUr83UAl3EuIuy7LlnyjOkYuAfHkufvFom/M5D8=;
        b=D6lJVSoz1F1rvPxkLGiQDiZuH8RZlvFjX618FHP53Z3/Y24EzyzsL9ZRHMGkpFrYSg
         DPLHXawJMDc98HYWMUi/i+BlBuRn66joSAOuGThj97xSG1s4ft6OO60EN1UQ+pS0cvkr
         USeEL+Tdm2v3I25bQI345ONMtra96BIS7EAuw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902844; x=1797507644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soVrZUr83UAl3EuIuy7LlnyjOkYuAfHkufvFom/M5D8=;
        b=BOgnpGtfeWqOnvD/cgdWkEy+yrC31axxROPn8W6G8IfZmSoNxFnwWECRO0ie677YRR
         2G8hB1nkhf0Q5Qz2NGz+QZcPOnpwZ33vik2RK+WqEYW4lg/3I+2S7PFjSsTUzFupaFxg
         Jcu3vmG1yJjjrtOqmCihDVEyFwg9HycHiLVhrAzZy8hN77mRKqOdHoURcxHMk5Bb/Y8I
         EoONbwUfts+GUHP/e1+J5vivPj1VJtnj3ShAWUTJlY3qHbh0U3vcdW0H7eUcvF6njMWB
         9g9hJnbNJCoZVnRiV0ouEv5kgavnRgETvrPSVzatCAX3Deqg9wW1ryMN+WmumAKaXr/t
         dgdQ==
X-Gm-Message-State: APuU4Z876RKaPC4KKNI6jj9O6EJwjyACrgOxXnl7ePkIYqUBu5pUfMHp
	nV7IzFS23HUk63gvegzYo5aahsEesbdRbc34PRXMvqdpvq+KzxS2LgcUkJR04KHjQ4pC1SDkMqG
	S4wtaZ6o=
X-Gm-Gg: AZFdTZeTxbPDi7oxU+7/1eXIfvPB9nNRznNqrFIcOBqunghInHs3XkH/DPllKrOUjiB
	90XlvIWZ6YZaDhDRVZmZNaRTAq5i813yEkvt2AL/Z4mtELJk+Vt/azt//weepMkdJsrOvmpfPSq
	rKZistgvDarigNotDRgHsAmcmjrytW99RiAdZDLw7TdoWcBQbLs3VLn5nrbzD5a5IIGIb3S3maa
	laSjZx8SyUA+tPp+/mq+//avR/i27rO0Bix1fuJqdYuz9KWox9vaq26pF9DbaNnRgsqkzm6ZSEO
	zXGcTTkpOxUWBwNL9V0ejz/tyzdZrPViZzdWHYAcShWPwVjLl5iseif/Bb2bCQ6+HwhSZN2Ohn7
	nNqNO5bQ8veqrm+7g+kgMfJyHUD5jvRlSSctM1ycq96SAxpIHNAjvALsnB5wDknULvVLGdIZ40p
	/4Bkew35ZIrAP918O9w6xKKBKuQ/cF4UvfwFVsAU754euMhu7t6+zUGfLsDx4S6TK+Vxa1siYhK
	CPCyB7TMpEISIeYEF37SCYQrts4BWItq0nHPWwFObO1vhM1RViseKDu8RlDySkUFbKWGotk1Vhl
	s2Mq22iJrHAGRxL+RAZVzsNpVEz5/QGB9NGB1Sg1sFu9qeXmWA==
X-Received: by 2002:a05:600c:3f19:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bc0ed18613mr104088325e9.12.1796902844192;
        Thu, 10 Dec 2026 03:40:44 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm58196995e9.4.2026.12.10.03.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:40:43 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Subject: [PATCH RESEND] Bluetooth: SMP: Pair without bonding when not bondable
Date: Thu, 10 Dec 2026 12:40:38 +0100
Message-ID: <20261210114038.698339-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

With HCI_BONDABLE cleared, a Pairing Request or Security Request that
asks for bonding is rejected with Pairing Not Supported. A device in
non-bondable mode should pair without bonding instead: answer with the
bonding flag cleared and keep no keys.

PTS test CAP/CL/ADV/BV-01-C fails on the rejection.

Mask SMP_AUTH_BONDING out of the requested authentication, as SMP did
before b3c6410b8c75.

Fixes: b3c6410b8c75 ("Bluteooth: Reject SMP bonding if HCI_PAIRABLE is not set")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
---
 net/bluetooth/smp.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index 3d914da84d6f..970f7ca8c0c8 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -1746,9 +1746,8 @@ static u8 smp_cmd_pairing_req(struct l2cap_conn *conn, struct sk_buff *skb)
 	/* We didn't start the pairing, so match remote */
 	auth = req->auth_req & AUTH_REQ_MASK(hdev);
 
-	if (!hci_dev_test_flag(hdev, HCI_BONDABLE) &&
-	    (auth & SMP_AUTH_BONDING))
-		return SMP_PAIRING_NOTSUPP;
+	if (!hci_dev_test_flag(hdev, HCI_BONDABLE))
+		auth &= ~SMP_AUTH_BONDING;
 
 	if (hci_dev_test_flag(hdev, HCI_SC_ONLY) && !(auth & SMP_AUTH_SC))
 		return SMP_AUTH_REQUIREMENTS;
@@ -2357,9 +2356,8 @@ static u8 smp_cmd_security_req(struct l2cap_conn *conn, struct sk_buff *skb)
 	if (!smp)
 		return SMP_UNSPECIFIED;
 
-	if (!hci_dev_test_flag(hdev, HCI_BONDABLE) &&
-	    (auth & SMP_AUTH_BONDING))
-		return SMP_PAIRING_NOTSUPP;
+	if (!hci_dev_test_flag(hdev, HCI_BONDABLE))
+		auth &= ~SMP_AUTH_BONDING;
 
 	skb_pull(skb, sizeof(*rp));
 

base-commit: b8897792d795f804fd2ae4ebda050aa26ea99485
-- 
2.43.0

