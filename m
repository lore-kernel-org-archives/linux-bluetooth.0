Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446140;
	b=vU6wfbOnSLDvptOMIICve5+Erk6ZoYO06SeMmMmKU4yXSytEfTFWvF71eiWiQa0nRB9b
	 Pfpt+X1CHWxv+UOgtktUYRb6xptqeST5bIGEbbij8xfeioWt+2Fkspu9V8BiITSE3RrBT
	 QNQz1CM8epGFh78K3WfJFSf+EOQr90XxoGb54xamvKm23PFUKvMT95GmjxTLtTsrRavUO
	 CG4mWO1XuVnIeBQx3HtBRoAJqfskxFDU6FT2pBaWcC+6K7ihha0oi4YmSN0Eei5m2JQp0
	 twd1ar7BJSMl6e5B876rCcDqlxpkcNQdroWsxVWB1Q7KCmoDocEAX9RcE6m+KrD/N0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScX54oVt4emcgQCvWfUWA3drVhX+FeYfyuaiHVMs4V4=;
	b=GwzOirlsT/oQdAQvO+ssDwV4deWlHkNxupxxBm5WGXQN7RTEvbUtIRo0IXmgd4tiBQ9k
	 2q/WoJRKIMGeiHKHD1Z0L+4XXob3+sWCzHLV9KiKBMB7xhSGeuuzYKeEwVNafMzfKoCGV
	 lqTvSNaQrac6QdQZOtJ7OIEarcXrVVwSK+VVA6EsvCKjq/xK+BBI2yXVVf7xWc/LDgYdh
	 E4SWv+7N2f5p2VrraYcH0Wr+iacpa1wdhLHrBGu4Y7FU6JLjXRZjlJd8sjM/+crIqQQ9A
	 FhwsYRKQctOtRHmAR+ph1YQNpVHhSCrk1IFTrpgJX/agGNKlzuwPHUsSWRzN35pxXhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFbAinNs;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8571D606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 08:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8571D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFbAinNs
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so5251120a12.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 00:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446139; x=1799050939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ScX54oVt4emcgQCvWfUWA3drVhX+FeYfyuaiHVMs4V4=;
        b=XFbAinNseB9N8N8yzB7yJOhrQ+3M10NdNr8+sD0Lvs6W8Bg1ZbwjF3quTTd9vWVrzR
         HEyvc6V94PJ7Nf7oBieYxj8r10CBCcP3ZG9DOWvu2RzncvTKMokdAeDX8Z+aOwWHRSSr
         wql9ha50gEtItruYMdHKoVnlGWGL/kEReYea6zYhdgDgdSkCcBCJotQj3YATCQQOibF9
         aW6CNYg8Nd/bwQJKpwgQN+/Qx7oJTf7xLMJN9HaNnMHDrheYGa65Y6edQGm26fiuCZPW
         4FUmapIhBEmn1uxJ6MWMUPn+hOmGgjnj3CWNOjRduccABLkL9/X7iBIhn6bM1XGBVTrQ
         0YTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446139; x=1799050939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScX54oVt4emcgQCvWfUWA3drVhX+FeYfyuaiHVMs4V4=;
        b=r36fHlu2Hdkk1kYr42cDmP6zZYq+A/hMwbdVo4Vrs/QhAA7G5frMt50AoU+zdCYhgQ
         0yN+iY0vSVhHwjG2Uoqxy7uXiZIzov7f5hqtpEaz88a1o5hMZhQDZrevqgWYt+QL5mj5
         RtlfDh/lEXzeBhgtuohzrbjh6Ru6pOiRGzZx9yxGMyuRFM06rvDEXwUo97SZeQ/tqS7j
         uRU3irXrMisPZmu3jCOkPhQrt6VtFkASVjGdLWDqVrQa0qEoTRgAmPxNTHIVioc2dtXp
         aDPR8wv+S5qjEDEp49fv2Me2kPhCaO0mag7QbmBxT//yPX1RKfMo2zxbunXAIJIHXFnP
         UzUQ==
X-Forwarded-Encrypted: i=1; AL+hErFMVeoniXiKqNOsz6lqrdg1r7BllW1XbnTeWZZul+wPsNgaYqi/aQM/e99DtuBDvcSPtNUj6dDr51R0cJYkle0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMew7+vWyqP7TKlOzOquEO+yqb2AaEm3HgFqPGJomx71f4o1bO
	tB/afqF5erGTXpd/gquN3m13neqShCsfKIeW3mbdaGqgLwcCWu9jrUrA
X-Gm-Gg: AZFdTZcdat1akGSZAUHnW1VXD+sQ8I0GyXn7+JaMu4dN5SJzH/yyoXX+Z2j+5+r+6AR
	SopELcQaAKAORbB6KoTAaAiNWtDZk33MSH68dyzq+U7fCPbuvk7sBB12SxduUM6rwJHAl65PjP4
	sDK28fh+5kQmppOnDLDL4vg7N1woaibW1++iMD8PRTe5JVVQsRtNhos8ov1XXaweZ2EI4Czx7pp
	ceGHFhlOeZ0c4kHfcD2My/IfaMA+2kItD9jz1dHDRbaOtc3d7nvw5LXo9SUTgouoiXB7I2dJKpM
	K7KCHDvmDaVGHfGxTovlSpYQ2G/J6oTrOjpW7fBf5+JzVY9BoKS6Pc7CjBrx94GtL/Iga9UoAll
	tqCkEFIkfYgEWNH/zbkkwloWx+vxdSqV5yt7Yw26IUbAYKDVoWSs/U7UJBDdPcTiNsggmC+NH1N
	vp4uS3sCOcTLswFXWdemSR0GgA4ouhwpE0hdRNPmrKZTgPiu6y7IAYsp1dvbMM4qtnO0JvLQXii
	vZLPBxit4UCP/5AZ79WRJh1dbvhM6tS40ni3wGo8YGSVK/i2tcMGnhgdX224mhaM4FHcLgNmEAz
	AdStXXMxxdE+gem4zKPj0jdCChkhlWG1TFH9VbPsQXaogyqrUJhVia0iQNmfNcxRkzxdpC3tJAF
	p4wYZdJ2aefE2PYzFyKHVFDvzOZ/ou3qNxymuX5go/Y/7qh2kAUPKQuBt8HRERKh5UoJqsqkccI
	TuOpWcbEjIG3/+TxMNgiVRQJDj1e2ZfD/c5HG6OsqxQIuqFV1P4ACyzEEyWc8c6rJNpPkRZw==
X-Received: by 2002:a05:6402:2b92:b0:6d6:61fa:c69f with SMTP id 4fb4d7f45d1cf-6d661fac8d1mr5545439a12.43.1798446138798;
        Mon, 28 Dec 2026 00:22:18 -0800 (PST)
Received: from localhost.localdomain (77-164-255-33.fixed.kpn.net. [77.164.255.33])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d6bf6e00e6sm3550489a12.15.2026.12.28.00.22.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:22:18 -0800 (PST)
From: Caner Kocak <canerotellie@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: =?UTF-8?q?Ali=20Ahmet=20Memi=C5=9F?= <aliamemis@disroot.org>,
	linux-bluetooth@vger.kernel.org,
	Caner Kocak <canerotellie@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bluetooth] Bluetooth: ISO: zero trailing byte in iso_sock_getname
Date: Mon, 28 Dec 2026 09:22:17 +0100
Message-Id: <20261228082217.47488-1-canerotellie@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Commit 884cf2cc957d ("Bluetooth: ISO: zero the sockaddr before returning
it in getname") added memset() calls for struct sockaddr_iso and
sa->iso_bc, but left one trailing byte uninitialized on broadcast peers.

struct sockaddr_iso is 10 bytes (sa_family_t, bdaddr_t, __u8, plus 1 byte
of trailing alignment padding), while struct sockaddr_iso_bc is 40 bytes
with 1-byte alignment. Because the flexible array member iso_bc[] starts
at offset 9, overlapping the trailing pad byte, the two clears cover
[0, 10) and [9, 49) -- 49 bytes in total -- while iso_sock_getname()
still returns sizeof(struct sockaddr_iso) + sizeof(struct sockaddr_iso_bc)
= 50. When automatic stack initialization is disabled, byte 49 of the
stack sockaddr_storage in do_getsockname() is copied uninitialized to
user space on BIS_LINK/PA_LINK getpeername() calls.

Clear the full returned span through offset 49 while keeping the 50-byte
returned length unchanged to preserve UAPI ABI.

Fixes: 884cf2cc957d ("Bluetooth: ISO: zero the sockaddr before returning it in getname")
Cc: stable@vger.kernel.org
Signed-off-by: Caner Kocak <canerotellie@gmail.com>
---
Tested in AArch64 QEMU (BlueZ 5.88 emulator; nonblocking BTPROTO_ISO
SOCK_SEQPACKET broadcast connect() followed by getpeername() as
uid=1000 with no capabilities, returning 50 bytes):
- CONFIG_INIT_STACK_NONE=y: byte 49 = 0x7c unpatched, 0x00 patched.
- CONFIG_INIT_STACK_ALL_PATTERN=y: byte 49 = 0xfe unpatched, 0x00 patched.

Build-tested with W=1 and CONFIG_FORTIFY_SOURCE=y on arm64.

 net/bluetooth/iso.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index b77f62c395e9..020e62ec0788 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -1761,7 +1761,9 @@ static int iso_sock_getname(struct socket *sock, struct sockaddr *addr,
 		sa->iso_bdaddr_type = iso_pi(sk)->dst_type;
 
 		if (hcon && (hcon->type == BIS_LINK || hcon->type == PA_LINK)) {
-			memset(sa->iso_bc, 0, sizeof(struct sockaddr_iso_bc));
+			memset(sa->iso_bc, 0,
+			       sizeof(*sa) + sizeof(struct sockaddr_iso_bc) -
+			       offsetof(struct sockaddr_iso, iso_bc));
 			sa->iso_bc->bc_sid = iso_pi(sk)->bc_sid;
 			sa->iso_bc->bc_num_bis = iso_pi(sk)->bc_num_bis;
 			memcpy(sa->iso_bc->bc_bis, iso_pi(sk)->bc_bis,
-- 
2.39.5 (Apple Git-154)

