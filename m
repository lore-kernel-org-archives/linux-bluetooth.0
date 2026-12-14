Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269334;
	b=Dx479hFbGV0D5yEq7dJ/dGgF+kBrK4iUYyTQ8ANZYaMT7YJp1pH/P3FzW12//UPUbQZ5
	 z7KlM1aXhl/tNXIlqrdRfm8TCaQ6OfeP71mPwLjqbqMuVQscEb8EkE46iYmf7lXlxQOHt
	 5Ch2FMznPQOCcBgXiQ8AGS5Mrvg1b0l/Mlei+9kJ073vUpG61AJx21WIK2AMjPSnoGLA/
	 2AL5najsXBGc4T5asZdgQQ+jc/2MlZAfgLOREwcIckfYYiWdZsZqpSqkK8CbKaAMd7qt8
	 sl/MkchbnhMO+d3v1dSVCWuM8pdv7n4Jt5izRmP4WOeOzyl8mGtEr3gn1Cd5pttCkgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rip9RC6v9SpIDzB9HnzI4yT3y6DcGUuRfRWNKvHLG2Q=;
	b=dohSs4nB3LNbRkNT3eG0i7MACpy8FlqZavwswbtWAkiOhp+QwwpeyvcX0chg6nl3uMjn
	 c5mPHhuPYGzpA78d2ACp7UC3ShzLuKCchlnGtGhm9pbpV+uC3AxIZb7ZoB+WalVoLuZK6
	 vCFV7+Mqt3vgOgmaJMqxeKJ4W8YEuWX8iNI4S+MeH4WkqOV59qWiJ0tT8tIMlb1I95Mes
	 hgzwLCb7HhfuneYmC/OJWBSc4lpe7WNFnMi/mWXQNtiGlR+rxfjxeAPxHEys1noHJO1v1
	 Lrp+/S0zyCgE75mk+J4BRZwBaCtCXvGauMOj+hXqVUh82m8pgGQOXrtJBVUO5TN6veg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erz1g8EZ;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896F0606A32F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896F0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erz1g8EZ
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-745497ac8fcso1362420137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269333; x=1797874133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rip9RC6v9SpIDzB9HnzI4yT3y6DcGUuRfRWNKvHLG2Q=;
        b=erz1g8EZe+v1ECN6uYQbpYa74c79iC9edGv+ewpIViRFPYfQIOil5l9L9FKf/ckJu6
         2kpTa1w6AFgBcIu3TFOJi24Q9+P9/J+k/UMyybwvv/w+rgyXK5anXVNogZul7kiuTtsI
         WddDGAWUXk1plD44IasZT7nvdkfIhObte0WqPkakGyIvFbuOZ5Qgf7tOPNCIfvTLrMTb
         solwQ0/+Gwz9dJIfW2it9DIuOWz7J8deiDdzZ2R5Xw+XAEhdHP5AIeFqJG4Lscc5B6lT
         qjvTE5cAMxUxN+9R+NYTZC9sNbpGASwJYg966x8FWKJAzFl60CfUofZ3WyENwkUZ/tRu
         qHXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269333; x=1797874133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rip9RC6v9SpIDzB9HnzI4yT3y6DcGUuRfRWNKvHLG2Q=;
        b=BJ5z4pdwrTl91C0IXcY1SfccFL6WPxhhYKMnze2PbLxcrIalV7By2Hkm0Gwz87O068
         kV34c6Ly3RJPDzwAUSgvB/QW2EmfC91xV1oN6n0Lk6d3X1vJ2MMCpRDH40VV2fXyBwPl
         mx7mugaTBvHrFUx7ukvk5sYQBd928wzCx402ygB9OIwTdFUMxYP6xVP4Ly9eVFErQHr9
         oft+9V45Ax+OBYPi2gbw25JLc5cg+8XDuWHt7ZSeYYGS7gBp+Iu/6LPldPHMWJDY2xqF
         0yxSJcZSzGqlNOatqUDZGiqzoAx98l6o9yG7WRB8kChrcyK7NeeVbRxIiBilrVQHr+Xp
         Sqcg==
X-Gm-Message-State: AB4q+uG7mz/fY5boU9Da+vD2Io4jgQw+mNaC68rprj2DUPJxQRQXNxVK
	tmd20idwKgx0gzLZ6yxgvrJQSpvs3bhJrghRj0fPyo3RMDRzmuVGLECEBpdexJF0
X-Gm-Gg: AZFdTZdf8PmaJXSbU5b/kmgoLrJOUvAEecj5tlSdc5wuF5AUHBPYMpzo8AUuCLl4x9M
	6rSyXe+7vEvW5xIBkB0+z11GmBlNDdumQqnjX9RYJ/cNpbatD8xUUtfSsX1SK6efccsBsXSFzRh
	fpfxvxQlFoJ3XO1p4szEcGqVKupbOWbKnofRx0wVQADS1ADD6XUWD6OYi+nwgAx4ldvg2o+pmU6
	nI5ipeAT7aSUJ5EMx9FlXtmxGyYRhrwYJ2TDlRoKlt36JyottC7Qe1Nrsx7HjwipK5EfYCvskr8
	WBSUBtnctXAXmTKmlOjkGoWcSnKjWVewiN34tjRxPuSIEIo3++Vx+1VRFfhEjKlagdcbn9xEaFJ
	4IcPR9Wg+nxoWbdprCwlSRcojRs6AavZaJ+y7zvRa8gUCXigD9ASCFcDyhEhSTQ3FkoO82ExOj4
	0GenHz0YnLLLKaSiDXgMGrKtLxlLsHTD5/rfxGvW1PzvRiPtTrV+YpOrVAEiE33baU8jyx12No9
	mNQf4Y8pmXCwOEZzqfkJsmTqAaevqr0I6AxG+r4GBB2+f11Q8ggJ4l4Ww8Kw2o8Ulxz8O2m1Gi4
	Tb0KwxcwNiGyWhJoWA9CbRe4BAHI1CzfdJpAr5BDkk2vRR1l7Fh/8rZnkd7FckehXTkrTwMvlA3
	ug1Vui05f/qC4+Dxci5YIvlWpoAwTqFWdDAcro33+FBFqiNvQ8+lsIF4=
X-Received: by 2002:a05:6102:50a1:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7db8e14ce90mr3532995137.22.1797269333394;
        Mon, 14 Dec 2026 09:28:53 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a147993d8esm2273169241.5.2026.12.14.09.28.52
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v12 1/3] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
Date: Mon, 14 Dec 2026 12:28:40 -0500
Message-ID: <20261214172842.1053796-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214172842.1053796-1-luiz.dentz@gmail.com>
References: <20261214172842.1053796-1-luiz.dentz@gmail.com>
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
meanwhile.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/mgmt.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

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

