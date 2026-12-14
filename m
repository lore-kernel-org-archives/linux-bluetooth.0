Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269596;
	b=Yf3/Eb9QlyUVKrREOZSmlYbqd2P9UX1EzhAqNlcUGP2UeP7DmSPk41ghfYugyn28rCvT
	 QU3g8ZSHPFO/uR3km0cwXUVrSZsVg76N7jSzNV4rWc5339FkV8qyTTsKXt/obcuQBtP8q
	 wc414Wr4TlrRB0sw3wTLOgE1JMaKBA3NWrBuJoii9MBs9YmroUXJE1BjTNazHntoDsSAL
	 m0SQjUQ8Qtg/5pFu9+/r4fZdDwApY6SV0CtSDwZz9ayAbbzC/ze15vNwnAjDvM0+XmaeW
	 hm/Effz33+dQbv/QR5k1855rGAhXd4C7izGjJm5XXcTYbCoqFh/5TK5H+hB8xXX8omg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
	b=s1hDUd8p33lUbTl88CAWfWX/bTj8E0RRjcVBKvQrIUE8QP4vMp47QsRFohTz7U0TKye+
	 FWj6qrm5QyXrT/fQiIudBeSoaATVsNrJobHtzdsyXxbw1VDPmuxXIRHfcbeHPscyWtfAN
	 7GDAzWOUsli/AViTowwNKmm3NY4NGDQNLUhC+SMhy53CyQRzE/u2FWwxfVMQiJwel2T7U
	 iU0Rsclqa0jAopea8yNLVP4bMi1yNVvCJx1AQmHIWD6CAeFC2gaXPxM2QVGBsOszbWmXM
	 ReEgACdnXFn9G49qnrHFIJQe5xIfGDX8OhFt0uAHqusfWEZzdDC6Ht1HNQAb79w7/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOIW83H6;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBDA606A695
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBDA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOIW83H6
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7a6e560f580so2338565137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269595; x=1797874395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=KOIW83H6LMaHHK8hdnLSZRvtL/2rzvhgHfyczb8OeaxVfKe3fIFaKRVwIPtmmGRsqm
         0m5KOM8+o5sYRg4jXHvyQjLz8uvk2Lq+2FYl2MzTW6f8nAUBUHzXO1IvyFRUFYAHkd19
         eFtU8U+u9xaukRH1rav9LyhAYAkS3qiBEG8KVS5QbDWcm2BBsmAi8lrKsryKz0fXAyq+
         kw30c5r+ite7/+agX1RYUd2D6lJG5KsFvdbpzjHlFom5B9LeoqEtDeeS2esvNnbTekv+
         94zGfVwR06SChWwTSQvKiZfzVQzPUH8IGHHIAdbmJ9omBQSBB4dt5dXaXajmigHPHvE2
         8KiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269595; x=1797874395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=90nSzoCY3fQWupKhIsgnHrTC8XNxl2JBBCvrk70Eof0=;
        b=H+65DSYvqVKeNd1iujV1Pp1KoXZVsJA8FciP+DiDYCvAg2sHGgCycriBkPhcImtBkF
         tMbz6/pAlYCOETwQl7PMWPMrJjMt48mZuTFS8fNYxZVO4Zd5B22buCJaYYcpc6Ha1/OY
         UQTnmogVtT9StfPJB25d4XaEEeouGECV0LJQjMeYNyJGlBihzPFrN5DcsyCZzOGhczeu
         WBG4B48MBHIUgz2pmtURzUI5HwF8QFZkEyo5Aly0E27Vj2h+R2NxMD3htTRH8flFZVgL
         tukbaOkOVFtmh2T+K7LodxWxUzk5lGZYlNpi+8kRwRKbxGC2syj3TmnY2cwsmPqOOcDY
         GYZg==
X-Gm-Message-State: AB4q+uEjtd/jWFqE7s6+q21mf5ClszvX4+HDoaEo5lLPKTPOoDPac8/r
	QHMQ4n339HZLnu4IEmxXmRp7RoCll9FecWtnPXQ+zQvCkpfI2VM4eZ9/ypRg7qHb
X-Gm-Gg: AZFdTZcceZBT44F5t5Z33nVG4a38UR1ocPs1JHOeiMs+x5B8SB8hKgEr9JpUPYVNhDd
	jiey6GdxuTIrKvVnnJhuYH8HzxkVmcs68x+Lyx8rEUvn4n/BZ1Sbrs6ct/bOGGCNZhLxw6Xp5Mu
	shVNlIHhxuWuM8xjIBCHfo4qn8Dq52+apnpYeS9n3fMYNTKwKX28E2IuDLil88GLaDQbEMNms7R
	I+6OUOPw8HgSQ0TLJnr7YLSs1B+JClxJNYly15+v1lPQwN2ZVHn03BFTkuzEXTWoXXnWG2mpQwt
	cv05S/dv9TiEeryDgTVdhyFcpbAUJjzlHO/uMI1DSN/gfSlDwUdFq9SFI1fZTrdFnCY3khvS1zW
	bjjGu5nP0Vglc6eU73ebteZVktdNCrE+jnMMI3mEsBWpjVi3ARlXMR8b/fq/VE014/w/JlqjPU3
	6Ir+BsdMAmpOXZte3X8UwBblMYZuDcoQWdgQr/iwqs9tv2urllxxCF0XkXywKExTNNTxzKq/NYM
	Jni5xUIFx+EazEDLbsp3Pkt6nJbDL4E8/qqMCBqnjDsPmA0TaB11ERZfHMaY6iPpiSuiHqnHb8e
	K5MRnN0h7P3SL3QmCxySdzePaQYmIW6Fp3YAtX71aSW4VbVWe9oKIOts90R7Un9+X9EdriTP9q1
	j5AmIRkt5LND4rhFJgLKDhazkApVl3eJrxqmxtkF9dYPtC2dPB2qJrsM=
X-Received: by 2002:a05:6102:943:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7db8e159191mr3778249137.18.1797269594865;
        Mon, 14 Dec 2026 09:33:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.14
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 12/39] shared/bap: Fix QoS direction when synchronizing to a BIG
Date: Mon, 14 Dec 2026 12:32:27 -0500
Message-ID: <20261214173255.1070867-13-luiz.dentz@gmail.com>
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

bt_bap_qos_to_iso_qos() is used to set the QoS of a broadcast sink
before synchronizing to a BIG, but it set it as transmit QoS, so the
BIS sockets of the sink, which only receives, reported a transmit MTU.

Set it as receive QoS, matching bt_bap_iso_qos_to_bap_qos().

Fixes: 6a03579d170e ("shared/bap: Add APIs to convert iso_qos to bap_qos")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/shared/bap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/src/shared/bap.c b/src/shared/bap.c
index 4e9be6b5c74f..649fac2dc16f 100644
--- a/src/shared/bap.c
+++ b/src/shared/bap.c
@@ -8663,6 +8663,7 @@ void bt_bap_qos_to_iso_qos(struct bt_bap_qos *bap_qos,
 	iso_qos->bcast.sync_cte_type = bap_qos->bcast.sync_cte_type;
 	iso_qos->bcast.mse = bap_qos->bcast.mse;
 	iso_qos->bcast.timeout = bap_qos->bcast.timeout;
-	memcpy(&iso_qos->bcast.out, &bap_qos->bcast.io_qos,
+	/* Used to synchronize to a BIG, which is only received from */
+	memcpy(&iso_qos->bcast.in, &bap_qos->bcast.io_qos,
 			sizeof(struct bt_iso_io_qos));
 }
-- 
2.56.1

