Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737294;
	b=clifqitQYdO4p9KHBfN6PLqd1nXeel2rdaZsH71U46sR6R6ZaGpI6At5dc6LiFipYqWP
	 2nrKQxHur4EyK/EeYEPc3wykf/HtEhSzArLEH8OZ4AKM0Gw1/CMnD62/8Bf9yxm9NE1vc
	 6k6g3Q85XRoR/KzTGwtrMuAcHaOXg46zBF6XnLzAXBfLW6t+WWrZbl91SVBL1IgGQ1JKg
	 mu3j8s8WB2pR065ltrry/puVWVdiXQzH/iFK2zkXFB/Hs+Da5GXObXAKzNAk2dvHVKhrh
	 lvN7EuLnEaxUCTPBydL5SE0aeUJhRVFxgebUInYW1GeJI6tjiuSHXkyC627u08NsOBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jIBj7dPwTTOMBFjVtEzxMkcHA90WegbhlAlQWPsqd0k=;
	b=wbLzgn51FzET3tdmQI/0qh+/dhCaZDp3WL9dPlOVChQafxETUM6bctqfDFs3cDZQQsk8
	 1bvMTGnKbUtwDXjQ7UPin+CAxZmjZUBvtaiSi5GXMTpwhlHDn0J09IYx84Wwxxg1+Brc+
	 K9xrjvV+GiqL4lZdpveEj61hgi/dtvtIf4vL/Q3LSdd7hDufrQyhQa6E8tojOsWLXmx+p
	 3DyJ6we9OicYS/GHT7Rn4LUPrN1N85JqUs5u8K4Z47VS0YbAFPPfSEfj7KQ71UyD0z69E
	 z8UoEKWtXUUgs2cE6sDwkSwgeyuRKQw1luXXzuAtg6fOkTa4C3+pbGR2fLe16k0cB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=cTKYjgWD;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF93606A681
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF93606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=cTKYjgWD
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5588e01920so64795166b.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:41:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796737292; x=1797342092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jIBj7dPwTTOMBFjVtEzxMkcHA90WegbhlAlQWPsqd0k=;
        b=cTKYjgWD3/pZyLit9dmilg0XES9ULf+02rwwzLZH1vMcyIjOWfPrzvp2ag2UbYAEsL
         XJ2tgEfZcn4B/TfdazzRuCFh8L89+PHZpQyz+zZEvnqrTpG6A/9WrWyL0uYx9JQsHejM
         hB0SlcdqBShVoWSvXYTmjxu/yoBQYOSFuhcPI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737292; x=1797342092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jIBj7dPwTTOMBFjVtEzxMkcHA90WegbhlAlQWPsqd0k=;
        b=tDgEkiJ0Ue0Dd4s1fuqjFRlbrWfhCw/jG0fBLdHjp651szfH6xedU1q2fNxdQhjh0T
         WZ35XPD40dwrPF0SEvkemTmFqUhmotpYSFVorTUslg/KRfBUFZ7jbLjHyq8a7GJS8B5X
         pLfAfvzffPrENx5fcDcx35I12m24erTQOaYQA+GmtgNBqXiZvk/B6gsRDcaFMW9H8Sy0
         +9JDzbMEkC98+jULDPRIHYJANOgeoJXz+LlYXea6WqccWprueX9tZ73EGv2GxweQkl0F
         o8VX9+QrJpnxIcR5cy3lMZeIejvyvB5GV5cIvG1Qs7+semFOc9i+/aM214PCwoA8Fu3K
         Y6nw==
X-Gm-Message-State: APuU4Z8Zw9oiSXw5ocuTpk/zrqMugxK7qomwZT5xrMq5hA3FewsiStcU
	5eN2//zVyk2O6sQBaDcOzBBf1i7DKqBhSRwQeADXcy9tH1JeWE0FeDF7g2HP4Dv3gPb4GKxtGmN
	FEa6hNLo=
X-Gm-Gg: AZFdTZcvEpW93E+JiyXWrIIos+rf+i83zKN/8m6DzrrLoxAukJmgfY8bixI8wFK1GR/
	ZzY23TGP3CdgPueqF00UPX7GNrZ+6YvXFC8C39Nm9BAQd6Tic4akuASr0nPF2Dk4tm+tw7906Ho
	GoNUHko6ofFlOqJyhGsI2cMQC5vkAsp14AJvZtuM1ydqEceICE+qcJUpY1HV3zUn9KmDMSJLUhT
	1CtVDPSmDZ9uJmMDXT5+q8+Wm0Wva6uUnDsKEYa2geSGCeMv8fdddlkkX0A/PuC2FACgpKR/wE+
	4nZkZgJilLvrkvZobSm2BfIvYaH5zlHzwaxgCXpr1fhwIBFpTSQJ/kG5zn4o7LoOApovFh1dpaL
	XQWZJtXtrMmUbr8whvIia+mSs/YW25fALSd3YMnDswNnvHgA1vIUuVJBxWtWj4WD0mjWG1sL56C
	PHuXqvCluwekl3YUJ7kHaORKStroLXFdbp7qnXM8YNHxshIVlDfL4oxoJeUtb9MvCQ6tCr2eD7v
	nq/tlr1rkT8+yhqrO0dL6OkGKM70ga3dXd3C8YF2me6kUZixX9LbUHuAkFiBUoTEf1qa/t8saMy
	czkVsbgBSbeXJ/oOoTL0ukg8xnArwDZ2VrE1TjdyM0/MhFB/PFuAisx3iUTM6C+YPQ==
X-Received: by 2002:a17:907:3d10:b0:c52:4a90:fb91 with SMTP id a640c23a62f3a-c5576f7b101mr220923666b.11.1796737291993;
        Tue, 08 Dec 2026 05:41:31 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm32813753f8f.53.2026.12.08.05.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:41:31 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 3/4] l2test: Add -j to send a burst for each line on stdin
Date: Tue,  8 Dec 2026 14:41:23 +0100
Message-ID: <20261208134124.2073685-4-simon.mikuda@streamunlimited.com>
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

With -j, a sending mode waits for a line on stdin before each burst
and sends as many frames as the line says, or -N's when it has no
number. A tester can then ask for data when it is ready for it, for
example after it reconfigured the channel:

    echo 2 | l2test -w -X ext-flowctl -V le_public -j

Assisted-by: Claude:claude-opus-5-5
---
 tools/l2test.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/tools/l2test.c b/tools/l2test.c
index 0a885a271..99f852734 100644
--- a/tools/l2test.c
+++ b/tools/l2test.c
@@ -120,6 +120,7 @@ static int linger = 0;
 static int reliable = 0;
 static int timestamp = 0;
 static int defer_setup = 0;
+static bool stdin_frames;
 static int priority = -1;
 static int rcvbuf = 0;
 static int32_t phy = -1;
@@ -1090,7 +1091,7 @@ static void do_send(int sk)
 	/* Without -b each frame is as large as the channel's MTU */
 	bool follow_mtu = data_size < 0;
 	uint32_t seq;
-	int i, fd, len, buflen, size, sent;
+	int i, fd, len, buflen, size, sent, burst;
 
 	syslog(LOG_INFO, "Sending ...");
 
@@ -1132,6 +1133,26 @@ static void do_send(int sk)
 		usleep(send_delay);
 
 	seq = seq_start;
+	burst = num_frames;
+
+next_burst:
+	/* With -j, a burst for each line: its number of frames, -N's without */
+	if (stdin_frames) {
+		char *line = NULL;
+		size_t n = 0;
+		int frames;
+
+		/* The whole line, or a long one would be several bursts */
+		if (getline(&line, &n, stdin) < 0) {
+			free(line);
+			return;
+		}
+
+		frames = atoi(line);
+		free(line);
+		num_frames = frames > 0 ? frames : burst;
+	}
+
 	while ((num_frames == -1) || (num_frames-- > 0)) {
 		if (follow_mtu)
 			data_size = omtu = current_omtu(sk);
@@ -1161,6 +1182,9 @@ static void do_send(int sk)
 						!(seq % (count + seq_start)))
 			usleep(send_delay);
 	}
+
+	if (stdin_frames)
+		goto next_burst;
 }
 
 static void send_mode(int sk)
@@ -1467,6 +1491,8 @@ static void usage(void)
 	printf("Options:\n"
 		"\t[-b bytes] [-i device] [-P psm] [-J cid]\n"
 		"\t[-I imtu] [-O omtu]\n"
+		"\t[-j] send -N frames for each line on stdin (or as many as\n"
+		"\t   the line says)\n"
 		"\t[-L seconds] enable SO_LINGER\n"
 		"\t[-W seconds] enable deferred setup\n"
 		"\t   0: don't enable (default)\n"
@@ -1505,7 +1531,7 @@ int main(int argc, char *argv[])
 
 	bacpy(&bdaddr, BDADDR_ANY);
 
-	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:mnpqrstuwxyz"
+	while ((opt = getopt(argc, argv, "a:b:cde:f:g:i:jmnpqrstuwxyz"
 		"AB:C:D:EF:GH:I:J:K:L:MN:O:P:Q:RSTUV:W:X:Y:Z:")) != EOF) {
 		switch (opt) {
 		case 'r':
@@ -1576,6 +1602,10 @@ int main(int argc, char *argv[])
 			data_size = atoi(optarg);
 			break;
 
+		case 'j':
+			stdin_frames = true;
+			break;
+
 		case 'i':
 			if (!strncasecmp(optarg, "hci", 3))
 				hci_devba(atoi(optarg + 3), &bdaddr);
-- 
2.43.0

