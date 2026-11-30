Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068619;
	b=KLrwi/xWARQfNi12Gu7Sq+kKYPFkd1j6AJ3OrMzogTD3phwVpXrb7+MT6y/nHta2eBLl
	 BsLRFz+5b27/zHaGunU2rQdz8M6CLpjvhJh1v+aHDZUca9CI7wewr5k4RhBgqSnpk+cqV
	 fpGchawpdqo4gffPkc8yRDYQiVPybeLJxN/4V3g41AcFr1V1v/eSl4kiVZYPAbR18ZBDM
	 Vp1LCUUWzQgSnC93t1/G0ohgqJS/463uRyhg4dGhDIc03MEOaPDtG2O6ZFm6d13NRyu6x
	 34FaBW9CjpJU1smXdvxiWMxQEZZ84H7IKo7APCX5bSNoDf9HQDWyFhwNCI2ua94Dwaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
	b=WhKyxp2uxNXw49tHlbcjNDsv3czKX3LL45ftUdas3bFuL/gdjIhE9fY47yeIZ+2+4c1C
	 Qesm28+j0hFzIko20994sFrlkG6Ed5pzSKYTKOFGteHp8VsWOpv581i2P66+fwwNM7Rhf
	 nQBuyQQ8wrVgTVzhnxN5vJPmjiVJiZHUBAUIei1Ez++9PMgfAjn1ME/dQhulaJU+5KmYJ
	 CiGlM2pFzR/ftUD+nfwq+hPfDtNHQT+BspatCD4BZlWLrMJYkv0rsj1OBQLpZbBV922Jx
	 9aLdigjetDbnlPArlH8PJU+n1g4JPiaRL1cEA05w5S9LzxvfXDGOComRP8cgJR40y5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9SoKSfM;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220F3606A320
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 19:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9SoKSfM
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2da166818so6545274137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 11:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068618; x=1796673418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
        b=p9SoKSfM9Q/qF28vKV9HVl8Fc5h0YXnr5KT4m8PijKMcSTh6duy/jtX05gz+KJKx4l
         WxCFZEN6fWoZwCb8yirCkqaRGhU/d298VRuKlfjD0MfllWif5ThTPwKWPrF2pJaX1WIM
         JpptdvHiz73+e1DKKNMNMNnPlJtnB44e4NUvChv5LE1SYoMr3P1Kp37VNU7D85V8L4nX
         ftA6R77Wkww8cpCas4N4Ikqta6byWqPoCVj5VJUhxC/Ok4REj2nb5ZSh603fYvg/S9lY
         KBRbiHoJC+s83dt3t/h26/Vsrg3PEhs8yA224xTwDfc14rQAKDhO1SkwMYkpHFtlWu/y
         9YrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068618; x=1796673418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nHtY5blApUvB9EYfLBb1NQHvODhU9oChsyrmjR1snfs=;
        b=yvbuvBEat9PfgW308E7lNLQg/lgo4Kr+cFOK6njkzQla82R/lG3HGvKjccvpPWK5aw
         P8yYf+JzBmjSe8eAUqQUGDJAey90O3AqbgGCQ2OCt9sm4Jdk9x16xK9BGeXANisDOCsF
         tFugWTCOyANIchloaMU1r21gU9cxC0+amZG39GDcI90cldQrZOu9AzJypkNxczfdyYP1
         /lMSZvlE73At6iyKJD6XQAovQ5j98pCJjMqi5Tu96DYZXYSs7O3KGpyhLy4B23BwXPZR
         mGfBuMuvjAFSsq51iWzvy5wZCfenvB6vyGoVQKAJHkKY0YjD1TCzwBGcoOnhRLk1erUa
         Gnng==
X-Gm-Message-State: APuU4Z/CaAdSSECv5aYNEO3vL+hjfak9tR1l0UdOMa7TvfVOjW44wjZa
	bvyG0AFiK1QevQzVSZQbGW4ehHnC+b8Hyovn0fIUD0bSxTD5T/Ls4dxgYCdfTx5m
X-Gm-Gg: AZFdTZfUmfxMMjoAAq5DwxZZ4LdN5WKPEoErHf8kQp7KfZ6+XX1uvfuZgd4pnaXJFXN
	16z1JDKmtJdu1p02Ka0fda7k0VgSIUfWYt6HgoM7e+4iNg182oo5a0tNb+UBxsOYEvVBi5awaKd
	8+QUXf4cuURvALJ7cF4oju0n3H9hQ6CvwAd2TQRB7z/KB8yu+Qe9KA1bzwfOAkjvdiKKB2zxJ3E
	K02J7TYjHhJUizQmAOy819jvDMDkLGOLKl0cDwGXAeJ5NjiPpbeBGRv6M7TCXF4O9UH025LtxH0
	E4jz97zjGCRbMknBKId+9WWfXACjElWCxriRTPLX/9dB4VJjQPWfvku49BjiDt+Bw8R0osniuuN
	WIYN6Jvn7O/xBkSjTS1HrwkAPaQ8/hA5gC+SoMq9HIwNHVZHn9/vm2LMctK9t4E5osxBKdR802K
	9N/9FSaJ7RycR2AGuCobXs5HmTre+1iSOPBywa34TBqAJ4/yqB96w2JDlLD4Y7SYal7mdcz7+sO
	8l9vF+2r57GqtS5zT9Kv2xJPrngmL8vlPl9nKETqR7YCT7+XQvvOry35sQrs5jqLZhV3s+bPrIh
	Kj/IFD0XkjZzMswOHtbC+wepDM/FkpS/aIYyXkoc37xFvZ2871FFL1tPPqqtPr98g40voRsBUP2
	4AJ4tFX5EisY+lb9f5zqgLgLTsW65E8SS4+CzN4KeZp2LCBLUr0dw0SmTfy8e3lehPplC+5DTR6
	SnBsw=
X-Received: by 2002:a05:6102:448b:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7d739462bc5mr23545543137.19.1796068617956;
        Mon, 30 Nov 2026 11:56:57 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6dec7cb5sm36694016241.2.2026.11.30.11.56.56
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:56:57 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v8 1/5] Bluetooth: hci_event: Disconnect if the encryption key size is not valid
Date: Mon, 30 Nov 2026 14:56:50 -0500
Message-ID: <20261130195654.560637-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130195654.560637-1-luiz.dentz@gmail.com>
References: <20261130195654.560637-1-luiz.dentz@gmail.com>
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

When the encryption key size can't be read, or is smaller than the
minimum, hci_conn_enc_key_size_set() clears the encryption flags,
downgrades the security level and notifies the upper layers with an
error, but unlike hci_change_encrypt() when the encryption fails it
doesn't disconnect the link.

The channels that were already established are not closed by the
upper layers for a status other than success, so they stay open over
a link that is not encrypted anymore.

Fix this by disconnecting the link with HCI_ERROR_AUTH_FAILURE, as
hci_change_encrypt() does, after notifying the upper layers.

Fixes: 04a342cc49a8 ("Bluetooth: Add more enc key size check")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 net/bluetooth/hci_event.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index a9b6a6ccaa03..7f86b71a3f80 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -782,6 +782,14 @@ static u8 hci_conn_enc_key_size_set(struct hci_dev *hdev, struct hci_conn *conn,
 
 	hci_encrypt_cfm(conn, status);
 
+	/* The link was reported as encrypted but it can't be used if the key
+	 * size couldn't be read or is too small, so disconnect it as
+	 * hci_change_encrypt() does when the encryption fails, now that the
+	 * upper layers have been notified so they can cleanup.
+	 */
+	if (status && conn->state == BT_CONNECTED)
+		hci_disconnect(conn, HCI_ERROR_AUTH_FAILURE);
+
 	/* mgmt_security_level_changed() only reports the change for
 	 * connections already announced to userspace (it checks
 	 * HCI_CONN_MGMT_CONNECTED itself); otherwise it is a no-op here and
-- 
2.56.0

