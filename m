Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737293;
	b=fpUvDt8cOrsANlb4syvyCPWIdHxDszTWewRvq3kSgHSlkrDmObK+KMIV0Z0k1wHi1VK4
	 0pp/3m8E0zqYtnfJoHsyPBWCer8SQcaOfIQ+VH6ERpY+R46fNsxvjExav0BJh9ATO4J7p
	 LeGXpGEbtps8fSeTuLhuK0Ykf8sRe8c/RQqnDP/MFz+rS71jusjNDMuE1Rmqw+Gdv0WcP
	 LdWbRXmmZYoyPAV9/htkVBIW29JznY7maixMm7H7hXS+H2+czF1tA6Apf3qZSOA85sL3Z
	 84WZiN0m+TyZDkIQUGsOSYKExMrJ3dPPm108uxc6A4pDGndepNfsKSx30mQSe8WAt9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9txECwrfPIlu+KXdc2K3q/9Bclm9Kmi3D6qeNG7QacE=;
	b=B2T40AMssL/M2csg2ti04LlGL9taingi7IHgOEZ/XlD61XxPwuF9ek2MVbWMVfInEUFd
	 YF7jWBfhnQyCTo/dgAGPFF37vjYc+M5dyvZX8LnlgNn00xkOuIGOrlFNOZhFOe2olgH7n
	 De8fu9/HKLoKnxpy76/2FzrSvlct9Ap/itkftrhVs1NBfoye6E2BV7VqtfvNt1Ut2t7Ii
	 jFdW7umZ/mfU5t7F86SbUS6dNAFo7qQIoI/IWU3YgqqMj9Nr343v1v+v5CgI/eGQeHEu1
	 k+dzOkNFS9E4AGDwvX6eQq7daFjbOJwzTH6tkWJ0XfVAKMxmBp4SZG1hZLi9aRMddFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=vyj040qT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DFF606A339
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DFF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=vyj040qT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso4632685f8f.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796737291; x=1797342091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9txECwrfPIlu+KXdc2K3q/9Bclm9Kmi3D6qeNG7QacE=;
        b=vyj040qTHUvGuJO1JNr4AD/5ZlkJRJQps8JbjYtalFysxkfgpD/0fWmlzQTJqUfZbh
         Xd+VCnpStQXFKP7mjK5ANs442t4MAvG4LQMmkE7Ohkt38q7OmWhHW8aeNuwGh7OC/9i1
         8zUzThya2PWFfn+f7o8pjU6nugkaLpCMVtiQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737291; x=1797342091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9txECwrfPIlu+KXdc2K3q/9Bclm9Kmi3D6qeNG7QacE=;
        b=e1YrRa/VetvE8zMykbQ9qQnJsneb8r9OOndN6udLgvXTpL5DZJrUz9t4QNskEM6gMn
         O1asodcglXsZOcUfmiKoTjoMbjlo0+wCHnUBZBjEpvLpVELhPFHdYjpZR6d+caqYWWAy
         8J7IIQSSUdJSUzEYHEfwz9uNx9SKXLS8w+yzOHMUquBrB4bur5AYzwgnEeLHrWaAZyRq
         Eylas+zTuZv5SarnoAZ541tQ37E16J2auME4VDn+kNDdVu4ayAUCR/MIPnxyKgqxjf4D
         Cl8xRsqtDGotfrotIPW05TfhNIcY7fK1Z3tURD6MiA23MYF4/ugg4Q42VCJiolyyLHdE
         jB4A==
X-Gm-Message-State: AB4q+uGwxLtiseNvUmK+WebRtA4aTJIAl8hpiss7xeBpd/oanASa/mNv
	PeHdkxCjBcfM8zmwT/cPL89k10zjj50DuwO83hTZh+TaPPSdIiy6nmS3cUyuJDKg/vpoEBYSn9h
	i9MqWjcE=
X-Gm-Gg: AZFdTZfqAq6mAOGUHIiPfv/Lqy6q9zyNpPK9NwCRQ38q7Qu6pyXoFGq5BNSxlQ8JLgi
	b5ElMdrH6ezEyJO5BiBKqohuAk4n6hiJwkBW8CintF3zxyO3zmXpF7wmGJzzcThUY6vUDgauJbZ
	ijYanf6+YtkKgHZm62Ck3GXJRRpwEzG4HJzyUNx2YGySmi9bFMgfI+susFuEZP/mwKHHi+yfIDC
	wiM1sj5s+0tzji08aAUO63ei5KRRe9zE2HUEk5/QAWPbEvPZe1STl1PHG3Sfe08VMELnKiWlFD8
	owCzb2SlMxhuAc9r+koT5K8z2uBK5X2KE4hs1hbZb7nT2K6DikA2acMp/Wl09ThjZEz9JJlM0T2
	n85dQPAx02FayUjowF80EZA+/EFISO9G0r60quqeZNVh8mqRUKv6JbGTsUbMz7cZ70dlziUYE6c
	sbTSA4zBG9On3TYmOcekE4jtdMv4U09oLigIXkZf9cxXoJiSmvuM5uhGy73CtTUVTfdfCURG3k8
	DvEUn/A7TKr7wYN0nUoe+UfPWv+clnIqTxcqqvWBz2PI861IVRkIe1wdbzz+CJdZf8buqojWs3y
	mhd4ZQT+nb0rn5FIyf4KednnFIYR1D9TkSG/N7c5LUOQvMu3Nyyecr8G4Y09tH+2kA==
X-Received: by 2002:a5d:5f49:0:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4dd46dff18emr6680976f8f.40.1796737291549;
        Tue, 08 Dec 2026 05:41:31 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm32813753f8f.53.2026.12.08.05.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:41:31 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 2/4] l2test: Size frames to the channel's current MTU
Date: Tue,  8 Dec 2026 14:41:22 +0100
Message-ID: <20261208134124.2073685-3-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
References: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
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
index 906d70dc1..0a885a271 100644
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

