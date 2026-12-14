Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269589;
	b=xR+Ods0TXo+7YDAFcXxU7h4egsn+4yuMlIlZnKrCKcJ8OKueaj1l+ajOiwM58esc5wwN
	 n3lLvSyNUZseVkU0mzeQYQfgN6dNLj0sgsoc7u6/uTqtFNfMiIuDmp4gte5aA/cIWxRig
	 V5uLITWrZg552F2K67wFe67JSxl9ZlOrt2xj1niRB2D4VZbe1Hg9TKkppTqyPQs0pCL03
	 Ega8Xwa7aSbp3d8XRwJQaoNmWzhEx2ntxaK/g/ebjmNh39kWtdzrg32hPm1sURStb9c05
	 9KdLNBwMj4WA7r533dKKiEVxHrIpxZqMrS6NQ6dc0QAtL89T0k5xDSaFkI/fUCcb0rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
	b=A5kQWbHiBeFTgEpLwWt8RwbVJGEcshWiEayqfYSwYsWLGlLFj4J4ltehGcMRHsdOyCsf
	 8oiJPoifCyF0WMxT5H+J0FDIhnQqIRajRs779CN4IPkJX0bKo6WRr6gMAVG9kOqrJbDYN
	 zTz6v7cWbvy2hvdgfnJnPgJQp0Y3zH1DZjZsjbmYmDicHvTVr+NHIqZa7kCejcIlABDzh
	 05eVO0VK9+DOYRZeLx2jGrNDETlcylM68bmStUi2xroAwH+CzhiBGm5oWcKtxbv9fgUHr
	 CK+GPEh3+Sy0FP7vKbkg+BEJSQGsh4uoHCLwJgT6wQp4VW4Fje+GSCMK1qVbTpcyGTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chDkfQuT;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB00606A33B
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB00606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chDkfQuT
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7cc53938a8fso2212616137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269588; x=1797874388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=chDkfQuTC7eOHb1olIFRFm5bRMqDkrfwylUk8YbSKGgGFsFHjRJm2JUKBSdPugjww5
         w+ueoQgP1AgfdkVusD1boLHl8D3k976hB4ofdPXdQegeisEKe747W+CZiTKHem5AS34i
         rzghTD/pdm/yxak6TOxZ+QYWYo7Gob2pqXiS0iKucXXde/azIXY8SJLrybIPXq5TPp5p
         TLpLbadto7ktPbQSnKp2JB/RO7Wl7VVYy4MKsZ+eMiyaRA6u2WcoxbKdSyuetpYuZyv/
         Zy5Eh1+S+LbdpvtGvaXlD72uXV2vEKrhB/UkDBVbvI3BgNha2EejbmFtv+4YVjzomB1U
         bZPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269588; x=1797874388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=L0/9rnjh7SOWeLdCmKNiykA7jQ+UNRk0pgKwRiiyXQE2QHcIixQg57nWNi3SOPoGs+
         9suIZoyk+QskbTH4UuXZY7aYTA7qhMACUvAEJGbaC2yYymnUdQ5s5bknGyGhJvzFQWHa
         B9Kusdeq9krrb8e3XEMMcTyWaildDCzgZpVIBNAeaBTlL75i4Z8SH/dSAp8SPBPk4JsJ
         5HLqh0d2qBoEotJAtUvCcv46QwV69vNtzinz6aAsJ6AN1GKHWszgzkbl0+YaY0nvLf7M
         1G/inyK5EzLdqvJvmGi+jJ/F5Ljoj/DJDC9a+a5oepKCY4RdrmrH15nSEP9kMm9jHNCV
         6mrg==
X-Gm-Message-State: AB4q+uGpyrEu7JO/ji0+HcgSFMrBrgsSewypwwQPpaZCUta9ieupjZFK
	ZUyOwMpQ7uLN6mLxsd2AM5m30Xg2lOmWTsE+x+oXo7EfVhMwFq2NFPhC3PLu+kkB
X-Gm-Gg: AZFdTZffUMgvlR1r1zdHfvFkRse1wGEFPUWOcb9xIUYVemi/KYkqykfYzPeTjHgYRWn
	PxEVvv97MnmKTuP//AaGEU7YbL6kPXIvU7pNaaZYOPhBJwk2XbAxJdHvDXlaDl5EqiI1+dGpkrs
	Gg7o+/VNmAUP/k4K2t8EICmm3PTjocCwyk0m4x0QaKSZ4Xt1Ez+XlAFxe3g9RXzvpF/OUoG5ETg
	NmIUckBww7rCuafo5a+3DC8jidEpUp5SAEy7qw9pjKZg+HxGVg1sfTj9x7ZBLx2LXOIo6C2WlIv
	6kuc3S09djv1oIPd3BrU8fWzH6qbJawcbaD2DXplV48Ip4IaYGNbbUsMdN7rp//35KqQdyw5Epl
	TqZPEgn2LH4dxEhRooBo0HXkckm/jIfpLdrlpZBfLPbqS/PgyIzQPrY9HFrjnGBetVpDdHFlpe4
	7bP9bUhxnLErOBu72pKuOAGO4P56ML3N2ljSiDRtL1Zs+mstPIeMfw6GlCLAcSH6IQOAlwa1/Ws
	p8Df2dU8bmzL7Ow/wlFyb0zh7G4o/2y8JLReCGhS7YY+ATIv6d/0Gn8Xb5Yy78id0qrQUzXEket
	8sT1dZ0RzIcXT+2OeXh8i6MxBF8ZDX/FG6cMBbKK0vp8mEalqrdyE3ZVjtHKpj8OqOgirUX+IOc
	WouhYTRrD6Kh6ZXuFR+itzVayKZASyd3i+IFpGjcdMbHzSSHLobjcZJiB
X-Received: by 2002:a05:6102:808e:b0:7c3:2b19:6267 with SMTP id ada2fe7eead31-7db8e1f1744mr3902045137.32.1797269587841;
        Mon, 14 Dec 2026 09:33:07 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.07
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:07 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 03/39] doc/functional-obex: Document Object Push test cases
Date: Mon, 14 Dec 2026 12:32:18 -0500
Message-ID: <20261214173255.1070867-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Describe sending and receiving a file with OPP, so both the client and
the server side are covered on each host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-obex.rst | 68 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/doc/functional-obex.rst b/doc/functional-obex.rst
index 6cca30978b42..349c84cdcc72 100644
--- a/doc/functional-obex.rst
+++ b/doc/functional-obex.rst
@@ -88,3 +88,71 @@ test_obexctl_list
 :Expected:
 	1. ``Connection successful``.
 	2. ``ls`` prints ``Type: file``, ``Name: test`` and ``Size: 4``.
+
+OBJECT PUSH
+===========
+
+Two hosts paired over BR/EDR, both running `obexd`, one sending a file
+to the other with the Object Push Profile (OPP):
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |     BR/EDR      | host1                  |
+	| OPP client             | --------------> | OPP server             |
+	| bluetoothd, obexd      |                 | bluetoothd,            |
+	| bluetoothctl -a auto   |                 | obexd --auto-accept    |
+	| obexctl                |    OBEX OPP     | bluetoothctl -a auto   |
+	|                        | ==============> | files in /run/obex     |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> files are transferred towards
+
+The hosts are paired with `bluetoothctl`, as in test_gap_pair_remove,
+see **functional-gap(7)**, whose ``auto`` agent also authorizes the OPP
+service on the server. The server runs `obexd` with ``--auto-accept``,
+so the objects pushed to it are stored in ``/run/obex`` without an OBEX
+agent.
+
+The client is driven through **obexctl(1)**, which can be reproduced
+manually with:
+
+.. code-block::
+
+	host1$ obexd --auto-accept --root=/run/obex
+	host0$ obexctl
+	[obex]# connect <host1 bdaddr> 00001105-0000-1000-8000-00805f9b34fb
+	[obex]# send <file>
+
+test_obexctl_opp_send
+---------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Write a file of 1 MiB of random data on host0.
+	2. host0: ``connect <host1 bdaddr>
+	   00001105-0000-1000-8000-00805f9b34fb``.
+	3. host0: ``send <file>``.
+
+:Expected:
+	1. ``Connection successful``.
+	2. ``Attempting to send <file>``, then
+	   ``Transfer <path> Status: complete``.
+	3. The file stored in ``/run/obex`` on host1 has the same length
+	   and SHA-256 digest as the one sent.
+
+test_obexctl_opp_receive
+------------------------
+
+:Setup: As above, with the roles swapped: host1 is the OPP client,
+	running obexctl, and host0 the server, running `obexd` with
+	``--auto-accept``.
+
+:Steps: As for test_obexctl_opp_send, from host1 to host0.
+
+:Expected: As for test_obexctl_opp_send, with the file stored on host0.
+
+:Notes: Covers the same transfer in the opposite direction, so that both
+	the client and the server side of OPP are exercised on the host
+	initiating the pairing and on the one accepting it.
-- 
2.56.1

