Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154774;
	b=bXMQhVCpexxaJFyTe57RSyVoYOFzmRvXn+WweWfQVuqZ5JlcFPFZytDIJGpXrvne+d/Z
	 OiNgIAbN2BjRSQH+/RyH4wC+c1W8sVug8klU0p1ixUZcyk1MUk8t/jBGwzHuRtR6YVWch
	 Ia5XKjtSg8cLy8Kk0NVPr9C2yUYJeBEVoZZt5qR8Hv/DRQa+Y38vnmO6enZ8kVAopqMd9
	 SkIfdwvbLW+qRICNAR/e0wh8l8MvBjLc+zOCONAHphKZm9mfCxAtjS71yi4vZDe+hXuZ1
	 9Y5I0pW1y8LPTKkNUfaVA3+xpGbO8w0TohZDkH8rF+s3HcbiVYg8YTx+97ZR/fuRfDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iwQ1kVvakepajVRBe+09Bi08kZmjiRoHAk5ymCpQigI=;
	b=mtpLRXgmmGP5xYw8+/aD9PRt9/+Jy3Sy8tDpCydCWlZShglTyjJnxrkiJQj7pBRWBh6T
	 VlgazG8hSaXwOgQWDeG5+XMkEfNhfJcwQK+hYwbbqcfv3rBOumAzv6ZAR/DnSRPgo49De
	 56CNd02E5UYcfp04635zPXB2+6hFDmDoyWJhc9EpChy4/gzERJ8cWvzZLmRYenkzGh9NS
	 fZ0fhWQ3a0GUwtkZ80p1HzcHdoqPWBLHkH59X7NHBF8przoNVBy42TSyqjSaA0TOYQ8Mi
	 4UbcaAFT5W93jWeOANXFEovhKt2qatwD88yr1XXGYdOuQQHIeabx5tFpVH+gmqxdANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=fq2DSufW;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55832606A320
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55832606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=fq2DSufW
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so7786172f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154773; x=1796759573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iwQ1kVvakepajVRBe+09Bi08kZmjiRoHAk5ymCpQigI=;
        b=fq2DSufW8zMLAJ/2lkWAEDSkL7JhFxHfphJw41w4gaNWoz1hAHOD7cxgJSZDMfnTHM
         hGZEEBEcg741TPu6HPAXKAiyq9H37xAMty/ve4vmM6RdT7b8PIgtRvaEggjRaY6f9jUA
         uVZDN8ceqWebAlWwpXiFxpapuZWmB4zjKQ6xk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154773; x=1796759573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iwQ1kVvakepajVRBe+09Bi08kZmjiRoHAk5ymCpQigI=;
        b=W+UoeOofUN5kKV4+i/c4y5b4ouwujMbUipi4wMKLGO32EGFImfTLIkzh5gJEGyJp5i
         /WLWnJvif8XhJLjATKOlKaex14f5llobp8HfqU6FmpB4c8KiLSbJNM0gdCL9702TA/2+
         3IUJSzDutBUzqRZUMiV1jU42QA7abRjtar1Le3S1tH4I1PHFkkd8uuQ8/bB3suDvZLXV
         odEWSUrpvjx+dCVrSg3ladMqCVyxi70RFG1dxAhijb1j8nTxBQwoNIQq2thAI1qbbPuq
         9pRaJm6wYLVLHVswBx0X/wGHPuTWVAakgNyDHN2NAd9SuImce5a+NCQlbI4HuvazhEQF
         PlGA==
X-Gm-Message-State: APuU4Z+asIlZg4kblDG7qCIcrHjUU9FOV6bCI07Tg8s+smVA0k73TWvC
	/c3VeEl51/WcSfig10hA2yshPy2GWLWAVNKDnjWt0Oi/sFM2yeET9/ANbc2RMIbc8CJ1Xnbjr2u
	SAu4U
X-Gm-Gg: AZFdTZeeVpgO4Xl5wi1zcUjZixlJJYHffJ9kyqnFzO3gl7nUpQWUg2w01aMrllj6wth
	c5Bz2IG/vYu3zNT22B1nz92SFdyIUj8ay0jev51byO+KSboFuwAyxkaIURWfuCzjVoCzFY1KCp9
	jIWzK2WMUASaGIpRa3S4Rjt0sCUmi9MpnZWIH7QK5SbxQ2QZOD/78MPkpIxPbOGcD1uRQY6prI4
	4GlaqAfPf9azW7wS5NnJkgOOxpVthydzvt3uamzE2ob6JviSPLRR0wBLI/LC2bNLwyB0IPscB1Q
	fcsHBIPfjx2rCpop8VHYN3GGP53iI8v987xNIfqTznoBHZQltbxPtvtiK1CEzlkEY6oGCr5C3EQ
	j3hi0gQ+dzDbi2QsJ0eA4PWelqZbYtgcJBwCwA9MOB4P2ehu7BLwR5d7T8T6lr7FghDytewTw0F
	S3iMaSIcCrUkGlyGMxMlSXcLgt7qxs6K9Hb/T4Hbzf1fS5P11mvHYbNaSSkiMmzK9uMf9G5h4hU
	IAfgMdmzaJX4ZwdB7PSgyuAI5VsT20OVfaxvnK9eb57+hrElu9Twr3FGJZnFE5reUKUBbU0jUYJ
	G3RMYR8fccTlwlzdh96OUWEBw6IJQfXfFn/rj+huRGyL+B3OaBFq2KGr4zcw3NegNg==
X-Received: by 2002:a05:6000:4808:b0:4a9:760f:1843 with SMTP id ffacd0b85a97d-4abb0d51e12mr75031007f8f.27.1796154772648;
        Tue, 01 Dec 2026 11:52:52 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm61239692f8f.15.2026.12.01.11.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:52:52 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v2 1/3] l2test: Size frames to the channel's current MTU
Date: Tue,  1 Dec 2026 20:52:04 +0100
Message-ID: <20261201195206.3563930-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195206.3563930-1-simon.mikuda@streamunlimited.com>
References: <20261201195206.3563930-1-simon.mikuda@streamunlimited.com>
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

Without -b, a frame was as large as the output MTU at connection time.
An enhanced credit based channel can be reconfigured to a larger MTU
later, so each frame is now as large as BT_SNDMTU says when it is sent.

Assisted-by: Claude:claude-opus-5-5
---
 tools/l2test.c | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/tools/l2test.c b/tools/l2test.c
index d7a52fe0d..ff89bd838 100644
--- a/tools/l2test.c
+++ b/tools/l2test.c
@@ -1059,8 +1059,36 @@ static void recv_mode(int sk)
 	}
 }
 
+/* The channel's MTU now: the peer may have reconfigured it since connection
+ * (enhanced credit based mode). The buffer grows with it, filled like the
+ * rest of a frame.
+ */
+static int current_omtu(int sk)
+{
+	uint16_t mtu;
+	socklen_t len = sizeof(mtu);
+	unsigned char *b;
+
+	if (getsockopt(sk, SOL_BLUETOOTH, BT_SNDMTU, &mtu, &len) < 0 || !mtu)
+		return omtu;
+
+	if (mtu > buffer_size) {
+		b = realloc(buf, mtu);
+		if (!b)
+			return buffer_size;
+
+		memset(b + buffer_size, 0x7f, mtu - buffer_size);
+		buf = b;
+		buffer_size = mtu;
+	}
+
+	return mtu;
+}
+
 static void do_send(int sk)
 {
+	/* Without -b each frame is as large as the channel's MTU */
+	bool follow_mtu = data_size < 0;
 	uint32_t seq;
 	int i, fd, len, buflen, size, sent;
 
@@ -1096,7 +1124,7 @@ static void do_send(int sk)
 		close(fd);
 		return;
 	} else {
-		for (i = 6; i < data_size; i++)
+		for (i = 6; i < buffer_size; i++)
 			buf[i] = 0x7f;
 	}
 
@@ -1105,6 +1133,9 @@ static void do_send(int sk)
 
 	seq = seq_start;
 	while ((num_frames == -1) || (num_frames-- > 0)) {
+		if (follow_mtu)
+			data_size = omtu = current_omtu(sk);
+
 		put_le32(seq, buf);
 		put_le16(data_size, buf + 4);
 
-- 
2.43.0

