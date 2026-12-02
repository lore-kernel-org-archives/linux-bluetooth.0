Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234510;
	b=1n1ivqkaprbZEEikm00SdYp9QWUhG2UgW3xYDiZOBkBzzVn62KSversbnjc6qxie68WE
	 aFBR0IqGHtlYXhkA/xhglKM2a4vAzJxLn/KzK87nHGRyXcEPhPf9DGWvJ+SFveNLvR5W8
	 MeBgIFUrHoJKhInAcRjN5YE1vE6SPzGQ1pWQoaF9f5OJGtvCvq9BsONWbYu+bVo4hTh1F
	 Lp7TJORmgDHmowR1dk7bO5vK1apL20VKztS6tMHJfMs5C1EIyC4QAbfODEEXyCoBNwRVA
	 xYDO59LN9SHtILDGOi09zyKgEzdps9qJe1m+HMQ61KGoOAfwwniwKmi2o53d41rWGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YkrvpSFDNSeZ1X4ox27SHQXgaSDqcOCzhyDpRLjM76w=;
	b=4cGnetBtLhylIcAgh6HRYlNheygKHApcvT7OJfSVmdPXYYHnwBqaRDeqrFCWx1IAdriY
	 tENQb4mPwsJRMeoMxmT+jqLq+aPjRroK4MN1uwxQeyCbellBS4xUiCGDVgkfnMLS2nZ/Y
	 i1RSkFZQ5ZXsv6jzXqZwZlUhyrMI/1dUE4vjMIieECjyjBxVX/5D6B8qHxzBjp3XgUdOI
	 Fu+LxCbYHjnQesZflGhq3H4ayeAKCznYRxyzJxWmlzYUAAFTKQ3UuVA2QrbVZx5syurI/
	 Us2bitMnYIlgk22Pjgbvxuu505R65gIA++PjWkoOv6RdSTn6S6Tiv7dhhxKpv+MxT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nauta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+dFIjX;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB46606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 18:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB46606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nauta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+dFIjX
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50b0de2139so929044666b.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 10:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796234508; x=1796839308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YkrvpSFDNSeZ1X4ox27SHQXgaSDqcOCzhyDpRLjM76w=;
        b=CQ+dFIjXY7cuWkRKUnfWoTUP3IgKEcGG9y38MMD9DZoNro1/oGXnWNaVaS7K6Py2+t
         /s5S/08HpMfTAR2kGB9T6Kxq+9l0z6Epnt8fZRuislUbecAZQnv4kSx5bsAUifAmZ480
         3bMuT4TUrQRCOb1AaoeLpxuXG2jGvthVn7Y1Mx2OaWyrxjrmH8R02qSOm+Koe4NPBROc
         Cy2yz++JCMmafEH9CjP8rIIT2ez3ssBgp0FWMpJyMXTn8O+o2KVnaHkSK60ZI8YSGf+y
         RLvFIeYtfcT3z2syQUIVJ8MWNavPIqG0S0f93qhwWAhP5z0j5RnBM1Jn7kwf5NORwSDV
         rlgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234508; x=1796839308;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YkrvpSFDNSeZ1X4ox27SHQXgaSDqcOCzhyDpRLjM76w=;
        b=V8YUtxWQQdFLJoQ8d9JbPHhtVDocplHc7Qm//Y+gEBDQwhcidLXd3OvubMlVG2XulX
         qzfsZH59HGzrn245gpXEYJjU2bfD8l5rEYGB7mKSX/47EsowCgFqyHwTXTKZ/8nXFWKM
         tCsTzMemBEyFcZQ7zhT9aPg2SWfzVW52MMna7Sn9ussn3zorfaAxQcpUVpj7IsCwH2CR
         ghXvp8zOqXgD7vbDHinePTypTTwcKWoeoBGf2uSl3p8VlVM866WQMn4hhqYplfiR+Bu1
         5ozxALysKiPC79JpDGowRDhSVr/MybJi+BrrE4KSxfcp+JKKkAFXMl/LobAITY7O9VAS
         ctCA==
X-Gm-Message-State: APuU4Z/KcecC4ZzsLtZe0Ep2jRC3qLFLnOVrU1HwYLAzWJktoT1NlONo
	sUgCecwl7DyJU6Wdmsejvgh7cJBx9gwKvEa4Ptgl3GNKWRxTvdLTr5QShB9circjMDLLmAfLMqz
	LKBLDnEKI0Gj8wxB+lXzMJkzFOyUnpTLdmyXKVJYYx7N+9MXNkNPbsy89fHNnmXQ69KAS/9p/ve
	uE7y6y9ji9O5gYAowBv6E8I1gJcZj7SXXdPUBbYyDdG1I=
X-Received: from ejqv22.prod.google.com ([2002:a17:906:4896:b0:c46:7c51:47a0])
 (user=nauta job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:7b92:b0:c51:df9b:8836
 with SMTP id a640c23a62f3a-c51df9b8986mr1368300466b.8.1796234507610; Wed, 02
 Dec 2026 10:01:47 -0800 (PST)
Date: Wed,  2 Dec 2026 18:01:40 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202180142.3189154-1-nauta@google.com>
Subject: [PATCH BlueZ] midi: Fix stall when timestampHigh is zero
From: aparilli <nauta@google.com>
To: linux-bluetooth@vger.kernel.org
Cc: Alessandro Parilli <nauta@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Alessandro Parilli <nauta@google.com>

append_timestamp_high_maybe() busy-waits until the high 6 bits of the
13-bit millisecond timestamp become non-zero, treating a header byte of
0x80 as invalid. The BLE MIDI specification allows a timestampHigh of 0
(the header is 0b10hhhhhh), and the high bits are 0 for the first 128 ms
of every 8.192 s timestamp period. Any packet started in that window
makes bluetoothd spin in its main loop for up to 128 ms, sending and
reading nothing.

With MIDI clock (24 ppqn) sent to a synth over BLE this shows up every
8.192 s: a btmon capture at 100 BPM (one clock message every 25 ms)
shows the outgoing ATT writes stopping for 135-152 ms each period,
followed by a single packet carrying the 3 clock messages that queued
up. Clock-following devices drift behind each time.

Write the header from the current time once instead. The read side
already handles a timestampHigh of 0.
---
 profiles/midi/libmidi.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/profiles/midi/libmidi.c b/profiles/midi/libmidi.c
index 349f5f7..d90f522 100644
--- a/profiles/midi/libmidi.c
+++ b/profiles/midi/libmidi.c
@@ -58,20 +58,18 @@ inline static uint8_t sysex_get(const snd_seq_event_t *=
ev, size_t i)
=20
 inline static void append_timestamp_high_maybe(struct midi_write_parser *p=
arser)
 {
-	uint8_t timestamp_high =3D 0x80;
-
 	if (midi_write_has_data(parser))
 		return;
=20
-	/* Make sure timesampt_high is assigned a non-zero value */
-	do {
-		/* convert =C2=B5s to ms */
-		parser->rtime =3D g_get_monotonic_time() / 1000;
-		timestamp_high |=3D (parser->rtime & 0x1F80) >> 7;
-	} while (timestamp_high =3D=3D 0x80);
+	/* convert =C2=B5s to ms */
+	parser->rtime =3D g_get_monotonic_time() / 1000;
=20
-	/* set timestampHigh */
-	buffer_append_byte(&parser->midi_stream, timestamp_high);
+	/*
+	 * set timestampHigh: the header byte is 10hhhhhh and a timestampHigh
+	 * of 0 (header 0x80) is valid.
+	 */
+	buffer_append_byte(&parser->midi_stream,
+				0x80 | ((parser->rtime & 0x1F80) >> 7));
 }
=20
 inline static void append_timestamp_low(struct midi_write_parser *parser)
--=20
2.56.1.911.g883d8bcb20-goog

