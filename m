Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743028;
	b=b9aIgnI1nVUCxw5CJjo7yjrCpOgPy9YwVmf6Mo1DkbuEanAgeeZRQit2T+wQ5LmX3Qpo
	 hgzVmxRbmc9ObSq7ImBDZU3puaEVP9wJ5VT4iPeD77HjDlOt6mgJUFUScCdP9jmQlNIhH
	 IqAnEai1lQwJ95goJxEWpFeDprP7ybe/INYAc8aMDntLBDfjB6xyoYroEmKMqfCs3TVyf
	 Z3wSlMtnXcVXH7CdmXRZ8OoBCEZnX6+xhrxd5TWkJgaXnORs1eIL4uOkTOiD3d8MjmR7N
	 GPW/NIAuJaR6wY3qSW6S7pgOauXdv46vMO78bctxpp+WaS5lGcPf3Of1nBg1wKu3Wxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ruu8gd9UofKhALH+hDuWvuD8IRbY2F/+6Dc7s/K6rQ=;
	b=GNnLN5bs96hCkL+fAxmSmmOwntqjYuB4W8kRW7p5wxQ1GLQZRyAEjPERBwj/qCohsNLq
	 JH5HD36DSkXX9njBXdy5HBqJJy8GK1xTsYY6QCgKa4JmbI7OSpdTd65emSZq8XLDNDyAV
	 u8jKUv9Zy2xpNAPM13WU7ZisylmPdISpBOTsCZxDBy9T8C7oGLRdagI5p8Mx8qJuUGvrC
	 GoI1sItzodJQWL5USaOSh+veO+SJUeNxK7AHfmwPAj/C2OULWC4VhG7skk2n7i9PgO8BK
	 q0b22lI+nKM63jk3AB6bnW3MD5BLJ7NEvlN+rB8YI9cm8Q4d9MKKhwG98FVpc+oS8Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbUmKrdq;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8307606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 15:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8307606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbUmKrdq
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f9938cso5483828c88.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 07:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743027; x=1797347827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ruu8gd9UofKhALH+hDuWvuD8IRbY2F/+6Dc7s/K6rQ=;
        b=CbUmKrdqUolFgE5+ZXH1MKIukvKR7v5LagXEnPk+rFr9nE8OZsRweRsq0g982G4ZaT
         RI3lKO9OAftomvhWz5OrHMAGxFYX6qmzVdXwKWyNzUTSExirteBAvGnrfPsZeHBw0MM2
         Vq4ZFQreG1H0mGEPR3PcZsA3DmhKo9YGfUG+7xfCIFzrswGWfcYqmfBtsFSe14LMxRWK
         wiuOyAxZMKi9VGIPs7fhPzUIi2jfVeZlgOMnY5SfnzdVHEhEGyiRmvmETRebbq8tQDKm
         QfsNKzPUmnoSoprMkvXR5CZPmgxjZ42aq4jAMa6fISXT1culRKcsim0kCY6tjjk225aM
         uQxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743027; x=1797347827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ruu8gd9UofKhALH+hDuWvuD8IRbY2F/+6Dc7s/K6rQ=;
        b=i9b/unFktOIIITjgKupj/Wf4DWFoYJGueps3pJNDz8h0Yo1qEstyA4P7/C3fe8XN7X
         OdBM+mIJRVyZmboSqEve3o2s6GDYbSTGZZbKvpbysxOdHDGcUrzrfVSh+uQmIBzxMwWM
         tWPLqSAJhYR3vM1S6t6HnzkWBhVVRMY9kniUp4rkVpfwC5dZzC7xrOMs3XW17ZvzV0/t
         +YkGmCtngEbj6j8jX7UCCP0TpGJb3N/x8x321Xq4ps1Jro6RjMaZfSs6rOboR3XZSjPo
         gMZ8QAH7Hh98SrvnIFPA9yt7HGi61D9GF8gVrwrK1+s/V+AC9jOAOd+Z/pE6oelx5E/B
         tOuQ==
X-Forwarded-Encrypted: i=1; AL+hErFOMC5CtBDvhOzBsg984j0gWKvIsqS/+ZuKn7TAaX9AIcxiZ4QHFvOvttqQRBBFf4itEl8FJfxHKTfW3sSP0dA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o/HHg3fynPdqOc8gc2BPSxukGSbEvhDj5WqHRZMc3SSzYCpgE
	bkUO788LQdpThYP5f4jwGw8T4K03+W1CrFB5eh4Vd8dGA47eo48p8cAw
X-Gm-Gg: AZFdTZdsJtGg6ad/86NOYsrrwfUrMFGCbPV8h3RABqzvcDSlXJk661pVcdja6Bt9ONn
	uNMnsB2ZM6kd7waiKwVbZYlMNdRvXUXfn/ONO0Mnjqm8PLV56JhVMGGW7eK6Pc57o7/XB2x5upm
	KfJ5XDK/Pg80BQ9HkZcTPLO4XnGCb3TWuIfjgOHIk9Uh/4pJ4KeEHHSxfhcjAud6p6QpngawiY9
	2g2OF8C2U0sRQVA6C7E0XfYSFcoQniFzwCTmKeVk9lUKwtIAt4s976x5nvxFiuMdom2w89bR3qz
	p++0yyO7vHacE25F558yE5foo1ZzdlCDwkJ2WXTKbpYf0i6s60CFp6Uipft5CvJJb4Z1XoKy+XQ
	bcUcZVzOKH+o5ltO6fIBzCJbCaLU3IW6lRUuCJTAH1vKFxQE+qMyd1aBG3wr8BYZIg451U/W9LZ
	MtDAxDxJ0vQFdh1o+Um2VX6RJC2cis8203QMeQaMENdDI2m5Zg5/QlT/rmG4YviOuf/SHkgm3Pa
	LwBh9BgKaKigYJ4ETgO2YmDCultvexfCvmouKUTVlbkxN/fd+EqMJha08nS4HnK44KuVeh37QVa
	Wj/bVzllTIijYfkEafMqip9Qr6irrMkc8HAG0oHyw75UhsutNdTayn9oUE3G2eTpz9SBZuc3wbc
	z+CWwY9ml0I3j0w==
X-Received: by 2002:a05:7022:286:10b0:1b5:f642:c999 with SMTP id a92af1059eb24-1b5f642cb08mr2123363c88.26.1796743026787;
        Tue, 08 Dec 2026 07:17:06 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm44935767c88.7.2026.12.08.07.17.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 07:17:06 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: Store link key encryption size separately
Date: Tue,  8 Dec 2026 23:16:05 +0800
Message-ID: <20261208151606.62341-2-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208151606.62341-1-enderaoelyther@gmail.com>
References: <20261208151606.62341-1-enderaoelyther@gmail.com>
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

For ACL links, hci_conn_key_enc_size() returns &key->pin_len to cache
the link's negotiated encryption key size. Once the controller reports
the key size, hci_conn_enc_key_size_set() overwrites key->pin_len with
it (normally 16).

Because hci_link_key_request_evt() and conn_set_key() allow an
HCI_LK_COMBINATION key with pin_len == 16 to satisfy BT_SECURITY_HIGH,
reading a 16-byte encryption key size on a BT_SECURITY_MEDIUM link
promotes a short-PIN legacy key to satisfy subsequent BT_SECURITY_HIGH
requests without re-pairing.

Reading key->pin_len back as a cached encryption key size also breaks
connections using a loaded key with a nonzero pin_len.
hci_conn_enc_key_size_set() rejects any reported key size below pin_len
as a downgrade even when it meets hdev->min_enc_key_size. In addition,
before commit 5d005ded2cb1 ("Bluetooth: L2CAP: Hold incoming data until
encryption key size is known"), pre-populating conn->enc_key_size from
a nonzero pin_len below hdev->min_enc_key_size caused incoming L2CAP
connection requests arriving during the key size read to be rejected.

Overwriting pin_len with 16 has also masked commit cb6f3f7ace0e
("Bluetooth: Fix setting conn->pending_sec_level value from link key"),
which stores newly paired link keys with pin_len set to 0.

Add a dedicated enc_size field to struct link_key, matching struct
smp_ltk, return it from hci_conn_key_enc_size(), and reset it to 0 in
__hci_add_link_key() when updating an existing key.

Fixes: c82b6357a546 ("Bluetooth: hci_event: Fix not using key encryption size when its known")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with hci_vhci and an emulated BR/EDR controller.

AI assistance was used.

 include/net/bluetooth/hci_core.h | 1 +
 net/bluetooth/hci_conn.c         | 2 +-
 net/bluetooth/hci_core.c         | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index a5a759e8f257..d7ca4793b7fc 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -225,6 +225,7 @@ struct link_key {
 	u8 type;
 	u8 val[HCI_LINK_KEY_SIZE];
 	u8 pin_len;
+	u8 enc_size;
 };
 
 struct oob_data {
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..e98ea72a150d 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -3529,7 +3529,7 @@ u8 *hci_conn_key_enc_size(struct hci_conn *conn)
 		if (!key)
 			return NULL;
 
-		return &key->pin_len;
+		return &key->enc_size;
 	} else if (conn->type == LE_LINK) {
 		struct smp_ltk *ltk;
 
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..c827e52ef807 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1350,6 +1350,7 @@ struct link_key *__hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 	if (old_key) {
 		old_key_type = old_key->type;
 		key = old_key;
+		key->enc_size = 0;
 	} else {
 		old_key_type = conn ? conn->key_type : 0xff;
 		key = kzalloc_obj(*key);
-- 
2.56.1

