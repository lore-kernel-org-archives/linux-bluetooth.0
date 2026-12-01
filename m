Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154803;
	b=3nDrBeQg4i31gLo25pOZ1AXQe5sHxtTB6dACthX07NNrfijV7qu4+t8BFIpqRaUMRHL5
	 bp5ocZnL3uVRVernuHieIPWG4eDZ7zl9AxHSyrHVt50F700pAESBrYpZn23CzwnLrUedo
	 CXBO3TvK5dZTaaOzDwTLKSgI8c7orBxlfobYhXKvaLgM5lKxkLPbaVofOxcJv5fKt/BcS
	 8eWaAx/T39emcoiT3zJ5TqzSsNY5WQD6mRZ0N69w5Zw3/obl7xMyYmY+nJ1AFcXhcpyu5
	 M/8k2Z9WJY1mUOrwcrHqTY4yWrLp8h2d1s2nNijXXCQnpM1mIL2IojcaETYpJ+HZ2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SMqfaErYDiZvPx537cYfFP3ZLPiyMVz3FQhi8wo2i7g=;
	b=h7K04bagjS/GcjMdwkZ+D2qnHc9VwWC8KvlyaITntUne/e66CvRSjt9Yk4787NSkNmDe
	 epQN5cp6RO8dGpnA1voQOOGJmod5Fv2cwWfqOVnEAjGJelItwWu32eBkCTXTmswqS8Zk3
	 fOxnEQt4C5kCu9ZkgqsAMr3a74FNBHDqHcYJmlhwhhyPFWkiEdQdmvPmv/Xo98ocm0pbB
	 6CbQmidZ/azxtjm3bSp4012aElZJEZ0VaKwhRigRKiIcjRi00P2lqjEClTyeoJeZx9PNy
	 5nLPjJavxLftFp8d+Yzpg2Igg8mG4lMSNGW30jzi216Byk+vlwgxQK33/cJPIDA+MFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=I7SRaSMf;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AC1606A322
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61AC1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=I7SRaSMf
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5634059f8f.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 11:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796154802; x=1796759602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMqfaErYDiZvPx537cYfFP3ZLPiyMVz3FQhi8wo2i7g=;
        b=I7SRaSMf80UBngNETW3kmdJlKPv+dTQjjQy2ZuxaXgeFS/jbfAhr/1AAf0EJeZBEt/
         NbUYP6fhAXz4SqJIJca1qjnD72TM/gOB01XFL+MPD2zZonrTUAfsns3EdGxpfMlv2s+y
         Pd8oZ3P+/Roq7qVdMlGSnaPxIPgrbj/8zS8Zs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154802; x=1796759602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMqfaErYDiZvPx537cYfFP3ZLPiyMVz3FQhi8wo2i7g=;
        b=2UlOu7cIUbJ/huVNtUUMRmwgiSEa05lcGjDh+Ob31qyp9vKGjONvPboo++hxf3uwqg
         kF5xenIemhne3iXjWfYLFRvSYI2dmIdIHVBNL88KW35HFR5jaHffiMEN7wfvtqCG/siU
         7GKA/RKBAvaR38ZwNODxOWu8lcUvLRQqNERMxaMioE6J1X+r/SO64HiqqK3pmn1N1IVJ
         AqCJe57x10cY038EyAaMJm3SUuy+f1SVu0M/tRk6uf9DDjMSMWrhQiWxDWskjh34g2w6
         kmyStzT490o0ySMKH+Gm9EdmtpV/wE6Q65KJdYGiaqOlFxLmAFZm7sqq+49uil7mfjKy
         Jxlw==
X-Gm-Message-State: APuU4Z85CJAlmqX0celA2cqhFUo/obJI+qMWjjSXzRc9nrfZj2eRwC5c
	B56jSK8KaiexhFOJJ+vXavXjnLK4c3QO9k3DBkpefazKpDi+wOKVE84qlMUHeZ8tCP5++uzNgaC
	bhJE6
X-Gm-Gg: AZFdTZee5eMD6ZZP6MBwM83qEoeQ+usHdXZobayICky8JZxZVwHVzxdeVwS8cDxkvkM
	7XEnQECgr1AH3luODU5b3sYSHnC2gswNIFGkG300/CFqwXh92IlLCE0FjU9Mom+jelE0ZUElkKP
	LZUwKFatoIKzLZyVJrR4S7XaBWp6DiQQ92JGIEVjfqWBqu9aWwNSk1Q3kaOSIjkb4Dk8FxVe+Oq
	JZWIharhBBz94LGjReQZSKLV7jgwYQiUx+eBmieNmEcT0SjBdI5AU73aUcn5/7fV3LLLhrc6t4K
	6dYgqiJAmGMaiLt78HvUEW+I5m+TSB37yDFd4lzf4CI90nrCpZMxHX1OQyswOvHDOW4LVG9qUzP
	kKBUEsurykeITkysxtWFNvMdxT5fDdbapq8GCfU0zW6oQYR/35NMatcEvGo8a4qwLqQxDVafYSr
	EbvGDfl7xNqhmP4mhBvibnqURB99VDLfmz5ZTdlF0kk9WDB/csSkWonH/mBi6JwL0lVSMz+jOrp
	HYAKyBi0rpf9H6zBMRR/cV0i9rPdRRY4s6ASc0lKxA+6HdsRC/IMVMDhxtBR2nTrXsc6pKX6flf
	muJYT0LsNeorvIrE8OTNPYmgxAiSnEg9uqVglFtCCkOZ1wHNlYJIRx0c4TVTww/FltndqVVDSss
	S4lL4xnC5op8y
X-Received: by 2002:a05:6000:4a14:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4abb6a26cfbmr70732346f8f.42.1796154801885;
        Tue, 01 Dec 2026 11:53:21 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:ee93:d613:741b:a9ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm71343451f8f.49.2026.12.01.11.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:53:21 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 6/9] profiles: Set the LE bearer for TMAP, GMAP and RAP
Date: Tue,  1 Dec 2026 20:53:10 +0100
Message-ID: <20261201195313.3564498-7-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
References: <20261201195313.3564498-1-simon.mikuda@streamunlimited.com>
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

TMAP and GMAP are LE Audio roles and RAP uses Channel Sounding, which
all run over LE only, but unlike the other LE Audio profiles they don't
set the bearer.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/gmap.c  | 1 +
 profiles/audio/tmap.c  | 1 +
 profiles/ranging/rap.c | 1 +
 3 files changed, 3 insertions(+)

diff --git a/profiles/audio/gmap.c b/profiles/audio/gmap.c
index cf9b43ca1..c196da8a3 100644
--- a/profiles/audio/gmap.c
+++ b/profiles/audio/gmap.c
@@ -169,6 +169,7 @@ static void gmap_adapter_remove(struct btd_profile *p,
 static struct btd_profile gmap_profile = {
 	.name		= "gmap",
 	.priority	= BTD_PROFILE_PRIORITY_MEDIUM,
+	.bearer		= BTD_PROFILE_BEARER_LE,
 	.remote_uuid	= GMAS_UUID_STR,
 
 	.device_probe	= gmap_probe,
diff --git a/profiles/audio/tmap.c b/profiles/audio/tmap.c
index 23e72165e..5c1e07b4e 100644
--- a/profiles/audio/tmap.c
+++ b/profiles/audio/tmap.c
@@ -172,6 +172,7 @@ static void tmap_adapter_remove(struct btd_profile *p,
 static struct btd_profile tmap_profile = {
 	.name		= "tmap",
 	.priority	= BTD_PROFILE_PRIORITY_MEDIUM,
+	.bearer		= BTD_PROFILE_BEARER_LE,
 	.remote_uuid	= TMAS_UUID_STR,
 
 	.device_probe	= tmap_probe,
diff --git a/profiles/ranging/rap.c b/profiles/ranging/rap.c
index f1717d932..727bba155 100644
--- a/profiles/ranging/rap.c
+++ b/profiles/ranging/rap.c
@@ -1216,6 +1216,7 @@ static void rap_server_remove(struct btd_profile *p,
 static struct btd_profile rap_profile = {
 	.name		= "rap",
 	.priority	= BTD_PROFILE_PRIORITY_MEDIUM,
+	.bearer		= BTD_PROFILE_BEARER_LE,
 	.remote_uuid	= RAS_UUID,
 	.local_uuid	= RAS_UUID,
 
-- 
2.43.0

