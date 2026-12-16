Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455290;
	b=kGqUhBYr2SY6B8wIvBgZVlwyD7QuaFKkLvrfViB1oYWD4HE9jhvuahPOtQd8JBG6KJge
	 /yMjMLGwQwfTLFWLTuIUUv5h1RJ61t9BLnGvKMqZonCeQfvMSx2XIaPvUF7+5pGRG3tlt
	 sw3nApCW3M0xSXAYKiXWrsGMgQmCl9VVgWw8jSG7AAZo5QOammQzYODUON/YrcEwQtAaD
	 XJ/sFVPSRADM4P2KvvRoEprsjXycy90/hQ2e7WbZFmg2dcB5CrVw+/Dm6kC69IMf3T1GH
	 Tg0tYzCWEyofquiIzEJxBimA0WnEhs9XpkTrCJRonxBP8SDAgYgz2EdrA143M5pFaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Twa+hx0K+7LutK1ivBZQbTiBb4lYu0MTNscschrTz/s=;
	b=WOcmmK+O42Wpw7pLQKiexL79moBZha8XBpxgeV/O1A7XMsHeD3Y2Vd5mjSJKekbvbgxK
	 IsM13foSr4jx0Il9jqdZoejVc1io+tbA44nrR9QafPZVcEnihgwKwH8TsVWn4DaQ18O6b
	 5E1lfQyoEVt0xK61Y87jglr9Oj/GRmmxE1J8PmUxC+OY4NG6CaVjnMU2GFWMDRC+40eZn
	 HvfsaD7HcdB3uDpEA2GRmyoVeB+5JrQETGgas9HP7VFM75Xi5CdxYrI5ttODdl/4L91cY
	 pC7RF9py3XB2WuecZB/inYWLmTuB32JoB2g9NlbMhvvULLH8yJUuxL4dfqXcjI4varQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXZ5attd;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53349606A6A5
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 21:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53349606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXZ5attd
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-78fb1fb9508so365365137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455287; x=1798060087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Twa+hx0K+7LutK1ivBZQbTiBb4lYu0MTNscschrTz/s=;
        b=WXZ5attd2PKieYzHMYzkuGsi17hhB3YvMwWYfCO0ZGtsQDjIfjUlXXkDBIIDeZtrjh
         vQ3cMl8LAgVNqxvhcL02PM/39GiMSsTnnFrjig0DEiIy0eYGfOp8RXWbWVeSsRC1nDnn
         CIJf0ct+wV6UtHBbzxw9WeNwjsNwOelKuEWh75CgqHngHcnkVjz3o3Vw3S7grdai6NCG
         A+AAPWGy5QrQhndaJAJzz0EGJUwSKpCd0HR0LwF1Ix2fP2rjRFQ10MUC0vNfD6uZYJht
         o1R/ch5jCSU9n5F/Z6glJrIpfgGOZpKSlQH8kmJihUXLP+F6OBifysm1/f8ERh/kZWzL
         TK/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455287; x=1798060087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Twa+hx0K+7LutK1ivBZQbTiBb4lYu0MTNscschrTz/s=;
        b=HgYMOvykxyR4Mw4uuZ7k4N6IJZ1ExUTZIhvVGNF7mgYej+flMNAaiJ7agV7EtrgqUD
         1MVlGYCYpMPU6wIhGXwkZgqSN8fciP25hcpPjxQqnjmK0j79NlrSqeehz9Nxp/JGYKFe
         N7tV65FiR4Eyioh0ecALeKz+xTTdCiqRdj5AmZDVebRgNHTpRUzLmMhRuevXLqZ3OvSc
         xN1iUx1qLyEytQQraZl9+6nEyuIUUNVxdwJRP8+W5tktFz6f+DkOsHyEyVaQVxHz5fTm
         HWVJFzmmoBk4XM1cB3Tt+BKUWzOrr4TWgEwh1vMc4mJxNY7kKhONAWWiCMkiQGebTpce
         YOHA==
X-Gm-Message-State: AB4q+uEDk/y/mnfBXJDabyo75dct+fo/WUQDotcqoHSwSpp7pME3bqYB
	IRQ074sGaQ1r0mBpoL/mG/bvFwqY8CTOuHCZFMrfkmU3zfW2OxNeaF2Rw8K0vec+
X-Gm-Gg: AZFdTZe+q7b2bkcW0N/5AOtREP4stpxBw6VD22iYeTU7bq9JJEpEqSlaVcoVSVMcGy7
	91Nks3ncSBCBUaN17FTjuFXiTsBuj0g1go7X9VYdCEcEb0bClUPOWRvvqtR0+UBrL5a7zmTDyIx
	3QShEpNkriQ9MxF3SKE5jOc0FRWiuQPPTItzEA7nDrnTGU+oMzL5DJRbj1197uiRixrfYZQ/HqK
	LFRZekBkry7tEeb9g9q9zsxJ/hzN++LTU+N7cS4b4p/GBl9eZa2wOYvYx6dVf5m4M64mQQ8b9bS
	O5ofW1/Fdg72h4km/PuODR4vZ3Li/wOM9F7UMxoJ2Rz3SWrZ6uvcYHMQmfJBJjzUEPNixN+OMy8
	F+t4Y89eg33RGt+ZLEEU2ORT+L2FUX7nQebL3GoJox2rvYTtkVm6V3v43bGZF/gDv/YbKyOg+x6
	4EVmbhR9R9FW4TjmgU9VpXM5lHOLaxOMmfa5B3ShNxbqnZiAxmOPRbjRIc1ncC44VEsctdcuiBt
	Zz8Q8Aee4xjsr3otEu17NpHt5ogIOxEwMwlBic34lr4wSCbQLATPqsCfyAmS383GeCQVZu/zQBJ
	Dn29mMd96/yQnP5TMj+DlHRa3JlHdp/FVU3rsRM4AAKBulavAMcbVUHM25wHcb4jh8r9AafobUf
	chc0A2ctUddgSOszIfGKEIi/oGxXVwWfincNecthICIdTH6lMPoWyB2lorqPy2ymu5cuRQHmo+x
	Pk
X-Received: by 2002:a05:6102:d87:b0:7db:2663:263f with SMTP id ada2fe7eead31-7dd5fb5b465mr529814137.21.1797455287565;
        Wed, 16 Dec 2026 13:08:07 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a17002fd6asm2119325241.1.2026.12.16.13.08.06
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:08:07 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v2 2/3] Bluetooth: hci_sync: Cache legacy advertising data after success
Date: Wed, 16 Dec 2026 16:07:55 -0500
Message-ID: <20261216210756.369575-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216210756.369575-1-luiz.dentz@gmail.com>
References: <20261216210756.369575-1-luiz.dentz@gmail.com>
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

If suspend cancels LE Set Advertising Data, caching the payload before
sending the command makes a retry skip the write. Update the cache only
after the controller accepts the data, as for extended advertising.

Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Assisted-by: OpenCode:gpt-6.3-astra
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_sync.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 49d2c1091d7b..d043f6155f7b 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1446,6 +1446,7 @@ static int hci_set_adv_data_sync(struct hci_dev *hdev, u8 instance)
 {
 	struct hci_cp_le_set_adv_data cp;
 	u8 len;
+	int err;
 
 	memset(&cp, 0, sizeof(cp));
 
@@ -1462,13 +1463,16 @@ static int hci_set_adv_data_sync(struct hci_dev *hdev, u8 instance)
 	    memcmp(cp.data, hdev->adv_data, len) == 0)
 		return 0;
 
+	cp.length = len;
+	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_ADV_DATA,
+				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (err)
+		return err;
+
 	memcpy(hdev->adv_data, cp.data, sizeof(cp.data));
 	hdev->adv_data_len = len;
 
-	cp.length = len;
-
-	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_ADV_DATA,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	return 0;
 }
 
 int hci_update_adv_data_sync(struct hci_dev *hdev, u8 instance)
-- 
2.56.1

