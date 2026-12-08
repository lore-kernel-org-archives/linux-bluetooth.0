Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745773;
	b=cY10K4qk7TYkPJl8B4o3tlEz0pE2glJhzP14X9Hq2TirOIxg5YryI7KWuRa3gbwZMEl2
	 Mu2fS+3AOIRqkmqNZ5p/3ZZOsjpFClULNuRpFDhX+c380VRgl8nZEFjAEEJ6uyzjx2fL6
	 NM4eqBJnvJAfo1SqRBbwe++vn+ULy0+h2lQnj8+8KzSle8sl/Bp1y1tva0E7q2HFerV/W
	 iHNufw76+tZ7LJ3UjxYp2AhPyGcg04lawtyNZulTB/Mm2pyl70ieAoqLYWTwTgN1CWQnf
	 28SXUxCIVbzqiVyiO2bttHAoJY5Njh4lzX9Vif57gc4lfzJ6bg/hFZ7Rw4YfhF/cnvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8aax6Ph/U8MkiDk9M1cF8TJEGWBMA/kkn0tBb+1PIn4=;
	b=taDXHuBYHZMlGkoztnPjLbQ0JngvA6ByBcguaYTBotZCQtBh8HMv6nkLKJzsooBEmYsG
	 IEp/i22nvCcHnDjHq4/X5W0dnOa/Ex2KPzijR0U6ji72T6wJwqG+9t8fwJCkPBoSLdBid
	 8SUpd8JeLxPWRlz0G/w4l6aP9i8xl9wZw1YK2iaCUu78t9GcBCmi2+WNc+CJNeYcgcyjA
	 /LCHoYDHJKlEp7+1NJ91nY1sxK+b7/6nl4ou40hymWrggvBpDcbELD8na8RW4e5rdUAGS
	 aaztbwKWGgTRG+bnI1FPrgPkOW1nWUOL/Hsju08puSg/D0GR6PIASSGWYKUuwK6FctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FigFgoay;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277F560A263E
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277F560A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FigFgoay
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e156fe905so602098241.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745772; x=1797350572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8aax6Ph/U8MkiDk9M1cF8TJEGWBMA/kkn0tBb+1PIn4=;
        b=FigFgoaydMtt6i6RrsA2+9Wn33XQN7LbFpB7x5pkio73e9NEbAQS5P0e1PPYP72M7A
         Ft3jqW12VflJO4BiAxQ3jyyEU6O87HXiX+6xHtMoedptKJP5Rvqyrd+cWMyRWdDM9qFC
         +DmnANSJA4Y21cuoPN4iKHyWWSyZbJA7jcuP9yXBbkuGtHqVwp/BT2z2u+R1yOI5PTTH
         Y6p/KbAcUO7oU1vv65FE23g2Zw2rucR9o0OPh0SkM9pRNxGo87n4bvdlhLvBwtbSGk6F
         limjo8x11hA3oNmBJmEcBUFQwkFH0ZZfTVWQZpgJpI472reatVdpgHMFszdYpTzl4phv
         rm0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745772; x=1797350572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8aax6Ph/U8MkiDk9M1cF8TJEGWBMA/kkn0tBb+1PIn4=;
        b=2eOCB090LMGQn6Kpwm/avTXclz/xFLqUHsYd4WvWlm/TrQGpYCStmEVCWWx4AUewpQ
         Y2ToAct8hj7hpmdkIFHd0YYq8y0BV5xVP8K/IcYHyqDbt1mZNgQcOPDgpjQEdZ8mDvxb
         GSEiaPNJgAQF71Q6i1D6uN2SsXoqnPhRfzeZhZBZq2fzwc9imizBT85TOhPBf7E/5sw8
         q/he6CNkqGCZlbaK1vwgspUF0dH8/bZcf8ghIBzq72lHwKXm8lGznUQvwdpa5gxJtpby
         VFntnkoRTcgtaKVSjlK6GfdMLFPe8U10oMN0n73hiu9LuhegxZO29U8O/wa8IJJrpd8H
         He9g==
X-Gm-Message-State: AB4q+uF8+5IAw513VYlbIaIBkXb+cCbsqQ+953Gtn/7NNJKz8spKzwqp
	TZJClsIm8/nP1O9RiVVlDAVuf/pl90G5WLZyZz9nVKZlqVOzew9bBMs5WYRDZZY4
X-Gm-Gg: AZFdTZcisZJ8L6NZZMtV+Zchm8NQL/XxzmH4RQIpxMXB7CH4panwut5IJlJ30B4Oqdf
	BoLdeh2yyFx7MY50i1yRJy4//CWChdoxIH65kt9v/GkGPy4D+NSq7cbTFiyVRqhcah+iN+C8crn
	Cg2Kw4Zhch4BBfly52BvT/McE2Y545hoPhH9dOAcW8Tuuy6BQcLD9U4MDkFeZPX22syFQdN2raM
	jfq3PiA/CK184cZepEokzZC4jlrV6ng8vCcuxz4Mimxw7lhaLifi74MVaIzjIa2EDSVkFeDxDuj
	ALUgroILnPbRvlnabIZElJNVZYbtM2904mRY2MJJp0zIT70c/4L1vZjfk2dyfm7iiBlSlk5ZSi0
	bJS8QaGxpMJvL2MqH+KXLyT8NqEo0RprJhHNKpdTxq8gpPQyBs7gpFpTjKpP/2JZNRYg8s2eH8i
	AtlWi8Z78kkSaO8U3xHhpzJaRUaX2grnwL7sg5j1l7E9E5O6hR2u/LXORwRXBDVGH2+kxFXmV2J
	LdxkVW9+kiNeXPnpxUHPvpIEVuahoym455gkpILeLz0fQITP1dbL0SMCj0rU9pUVW3icNYvXaXl
	MvmGb0fR4zICMMGANrsYAEOjA9ex2PRXN/0wJVGvVWn7+Wp7+l3KQPR3AcCH9CVgD5P5P8Ibe9t
	eg4wvAnhI9irxelVwnxiOWh7Edx06/h+BE0hynoIfwG7jGuujcO6hZ81M
X-Received: by 2002:a05:6102:a247:b0:7ba:b5ea:c4b8 with SMTP id ada2fe7eead31-7db315acd3bmr1625547137.1.1796745772071;
        Tue, 08 Dec 2026 08:02:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97bd767sm6685515137.10.2026.12.08.08.02.51
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:02:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 3/4] shared/bap: Keep recreated IO connecting on Disabling as client
Date: Tue,  8 Dec 2026 11:02:39 -0500
Message-ID: <20261208160240.2562975-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208160240.2562975-1-luiz.dentz@gmail.com>
References: <20261208160240.2562975-1-luiz.dentz@gmail.com>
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

If the server terminates the CIS before notifying the Source ASE as
Disabling, the profile recreates the IO as deferred for the linked Sink
ASE, already in QoS Configured. Entering Disabling then marks this new
IO as not connecting, so on the next Enable no CIS is created and
Receiver Start Ready is sent without one.

Only clear connecting when coming from Enabling, where the CIS may not
have been established. When Streaming, the CIS was established and a
connecting IO is the one replacing it.

Fixes: ae1b7f6ba805 ("shared/bap: handle inverted order of stop ready and disabling->qos")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/shared/bap.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/src/shared/bap.c b/src/shared/bap.c
index d63160c2124f..4e9be6b5c74f 100644
--- a/src/shared/bap.c
+++ b/src/shared/bap.c
@@ -1652,10 +1652,13 @@ static void bap_stream_state_changed(struct bt_bap_stream *stream)
 		/* Client may terminate CIS after Receiver Stop Ready completes
 		 * successfully (BAP v1.0.2, 5.6.5.1). Do it when back to QOS.
 		 * Ensure IO is detached also if CIS was not yet established.
+		 * When Streaming, the CIS was established, so a connecting
+		 * IO has been created to replace it and shall be kept.
 		 */
 		if (stream->client) {
 			bt_bap_stream_stop(stream, NULL, NULL);
-			if (stream->io)
+			if (stream->io && stream->old_state ==
+						BT_ASCS_ASE_STATE_ENABLING)
 				stream->io->connecting = false;
 		}
 		break;
-- 
2.56.1

