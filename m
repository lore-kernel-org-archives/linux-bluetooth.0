Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698371;
	b=vfYEcTsODJ/kfThFwuul69pZck+8w7tBeezO/ngO7J3/zcgxpRzMgIVi9nxQXFGlrngI
	 RpVEBv9h3ZouYkbmUsn+hiAZERmnxnN1aJoQwTdBUFWxLuxaZc+91+F0tUCllM5Jj24yc
	 SrgbMa6LE3mNUwXmdVbqe/7FRIbEbUn4Wapk71GIsRTImdICEe4DR5o4NMjjjOY9pd9uG
	 Bk2ocnUqWZ9mMdYu7AJlAVD/hJsdLoLKs4lT3e3jRuYzSpTAW4LHGGUH7/1nUV3iQfU6M
	 Rnsg0Cz4yjqOCjtbP/MXDVGdjCdE0gy0UaaLxk2722HXXHVs0zFyBg6uHmEnJknjloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2UD+K4hOPWdUy2xJiSJnR0Ln4y6vh79Kn4DrHfFrXbc=;
	b=p1B8IqD2+0e5dJNY+2EYMqPpu4HXxehnc89F45RjibgoPdjoe/TaqHLEZOCAJhkz1aRo
	 Oa10rD2aM6l3D6GXHNHZLOtsuoni/CqZdwH1Qmz4wI53GoJMewkZZoau2vQAUeofGlrSN
	 btuTK5MeTiGDRqpx+C590twWmBa7HwQkQUcGIIswh+AQmv+DBPBUvzxNXdgMpu4TkAsFY
	 Zyh+cFJOlm/oXzTdaDj/ma8F5nu97JGntTLeru9UFa74HD1oxjzLz8c7OgJRZyCyvPCTk
	 oDTsE/rlo2XEtDAHB1VuanzQW0DZ65FNYMtdzUQtdCO+ErBmbQZxu67QuQV1hDSR1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoR+4zcd;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1C6606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 16:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1C6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoR+4zcd
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1265829b3a.2
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 08:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698371; x=1798303171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UD+K4hOPWdUy2xJiSJnR0Ln4y6vh79Kn4DrHfFrXbc=;
        b=KoR+4zcdakhXNvfDUpsyhB0IXEYoERqWDPBf87EFo5K3wGcbgk+j+p8QRq4izEezEZ
         X+Z+up/T7xNZXT4+tivqdhXM555O5OnJMOViwtK4ZuTC5p6OST2Cy1ZV5tI+s3pjfNci
         L5YJ5G4fyBZGwgQ4/UoMWmLkmMwqg6irqQ8x66Pfh4EbY1gmjGFiJFUao5Cx0dshkMNF
         3DpyZP+SWt+0qXR/WNe7DnzqVC5YxsgTDJYgCemGhlX/bwT0IwmXxKEsb8Cs22Vi6K43
         5gBrVPz6mr3uyanAqbXF1yAsS+Gu3LENBSGdFpq7uOC5TBUFp5crKKIQ5KThGbFvquf5
         SG8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698371; x=1798303171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UD+K4hOPWdUy2xJiSJnR0Ln4y6vh79Kn4DrHfFrXbc=;
        b=Qr/OQWU5I9EeCVmyT6oXKqYEJvPUiFXDxv+A5pU0rk31s4x2uHCOFM4KHkss+1Gzcf
         ffqkVqYOvyW0SQPwVwjlc23r0DEOcibPFUbnD76PSZfiMZAqKNdanMfzQzUsudPXHXiK
         Jd+3VGAeDN7lYnqi5kV2esghkTdHHo5ieAGKpq3LaoB4rwLjI0D3hqBR2pbB2KhrnhZr
         mrhEsvixf/bewIKpObkvzP1jrWCEZHriWzR9ojlLCswIYZQC+0Rw5vmbeEagcpr+B5nm
         ZTuhFEYpIIjOYI0YNxny0MvpSWs3Ig/mYNS5aR9oRJXwoTQK5JC1MFqDb9SMY0hGpF07
         FSeQ==
X-Gm-Message-State: AB4q+uFatq+ZjznqGoAyUPwlN8aD+TWwww4u15JztV0OkCdqXmZ0cA84
	uCE7nqVr/5TsAsu29nW6SiP+6K1YFBj8BwOqOFm18dZ/iGP9xf1UrJ/imapgziCl
X-Gm-Gg: AZFdTZfURt66JJsZjIQNyDUQq/l6LZCYIrRHF2QV+JimMRsByr1Kh97jYY4i5gsmjLE
	MHaJHXTEuxBpvSdVCJCXBiBpr7Qqb0zLtoWIH822gLclDd8MrV2c9ENKMZ6MIvvE9/IbJk3GW9Z
	5h6brEoEg24JqQlGuNijhEjI2N0jiIN99p9Ed38Vs4CdGsgxa65wV5ESos8sa1bTBhyYlXeAqC3
	lE5ayplyNm0K7j9rJrnjNYEhr0r0/S5HlHkDA2b/jaqQFqIbTKICaWml4ZPOgs0hCLf/xeze9+E
	/WRepROD9gtCVT65bKVUlZDN7uTdA/7iyBH+VnTJL02UF1Rx7B7zfyTFSda6atL/sNXGs6UD4Hv
	bwb5+FJsFjg/1lFzwjXD1TIfaZv12nfQLjZR4U9uurXBDw/4aOM32Fez+tgn6Ed9Pc+wwB/QvQQ
	iAD3h1boFIZHE2mmYTDuO7D6qIgKcabk8gO8gBEW79aQKlf31AdNBui3sUCbXonoftUGWRj4LXF
	jAOa8WrInYBsZKCX4l2x/5/DGrQpDhbfw14972j/DXcIumulNSiN244Gcy2Z36QRQu2MHLuNK2G
	9Vx8t709YTFiiofOpd69IEEul+QDtq2ysP3GJtHNhZayAVwI5ztm+q/zyXKGMXzrCmiZUkAWRIk
	=
X-Received: by 2002:a05:6a00:999:b0:8e1:cbec:c9d0 with SMTP id d2e1a72fcca58-8f246237de5mr1414655b3a.42.1797698370470;
        Sat, 19 Dec 2026 08:39:30 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm1616545b3a.36.2026.12.19.08.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:39:30 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH bluetooth] Bluetooth: RFCOMM: free remaining frag_list on rfcomm_dlc_send() error
Date: Sun, 20 Dec 2026 00:39:25 +0800
Message-ID: <20261219163925.127485-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

rfcomm_dlc_send() detaches skb_shinfo(skb)->frag_list and clears it on
the head skb before checking whether the head and each fragment still
fit within d->mtu.  Because a remote peer can shrink d->mtu via an
RFCOMM PN request on an established DLC between bt_skb_sendmmsg()
allocating the fragments and rfcomm_dlc_send() taking d->tx_queue.lock,
rfcomm_dlc_send_frag() can return -EINVAL for the head or for a later
fragment.

On both error paths the detached fragment chain is leaked:

- If the head skb fails, rfcomm_dlc_send() jumps to unlock and returns
  -EINVAL.  rfcomm_sock_sendmsg() frees only the head skb, whose
  frag_list pointer was already cleared.
- If a subsequent fragment fails, only that single fragment is freed
  (under spin_lock_irqsave), leaking the remaining frag->next chain.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, kmemleak) by
sending a 3000-byte RFCOMM message segmented at MTU 667 while the peer
lowers MTU to 1 via a PN request:

  kmemleak: unreferenced object 0xffff888104ff2b40 (size 240):
    backtrace (crc 649f7768):
      __alloc_skb+0x141/0x6b0
      alloc_skb_with_frags+0xdb/0x830
      sock_alloc_send_pskb+0x839/0x9c0
      bt_skb_sendmsg.constprop.0+0xbd/0x5f0
      rfcomm_sock_sendmsg+0x3db/0x4f0
    ... and 3 more object(s) with the same backtrace
  kmemleak: 5 new suspected memory leaks (see /sys/kernel/debug/kmemleak)

Break out of the fragment loop on error so frag still points to the
unlinked failing fragment and the rest of its chain
(rfcomm_dlc_send_frag() returns before modifying frag->next on error),
and call kfree_skb_list(frag) after dropping d->tx_queue.lock.  This
frees the entire unqueued chain on both error exits without freeing
skbs under the spinlock.

Compile-tested on bluetooth/master (b8897792d795) with KASAN and
-Werror; the fix itself was not runtime-tested.

Fixes: 81be03e026dc ("Bluetooth: RFCOMM: Replace use of memcpy_from_msg with bt_skb_sendmmsg")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/bluetooth/rfcomm/core.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e6af6f5f5914..f30436a87be7 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -654,10 +654,8 @@ int rfcomm_dlc_send(struct rfcomm_dlc *d, struct sk_buff *skb)
 		next = frag->next;
 
 		ret = rfcomm_dlc_send_frag(d, frag);
-		if (ret < 0) {
-			dev_kfree_skb_irq(frag);
-			goto unlock;
-		}
+		if (ret < 0)
+			break;
 
 		len += ret;
 	}
@@ -665,6 +663,8 @@ int rfcomm_dlc_send(struct rfcomm_dlc *d, struct sk_buff *skb)
 unlock:
 	spin_unlock_irqrestore(&d->tx_queue.lock, flags);
 
+	kfree_skb_list(frag);
+
 	if (len > 0 && !test_bit(RFCOMM_TX_THROTTLED, &d->flags))
 		rfcomm_schedule();
 	return len;

base-commit: b8897792d795f804fd2ae4ebda050aa26ea99485
-- 
2.49.0

