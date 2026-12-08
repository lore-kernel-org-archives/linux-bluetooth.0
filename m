Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736508;
	b=pu0GfRDzsorsTk2l/IciWyKUIkvPCTxtHRwkoDuKwqQLNQYf5xUiXvN2v+bUmbnGtEW6
	 MNy6GgPEe4Wkv/kcEPVGJyNZQHY5UZqR5hoaL0x2wPg329TbOBbp07/C+c8yCZe+CUvtT
	 yqdabNfQuIsPxHl4R1CkX1E30LLKorLqtPi3PNK2K9FhX7ZWf4b3MBDnMmdcoHTkEGlkl
	 dkbjM2TQM6rFnLIsP+6sWLjHusRpSRc0iOg6Emqd7lDV7r1w199JNmWhaZRZdKw6USnOf
	 dHrqOPR5aa02py4bbPvDUl1YAUFKUk5FvRhqdmqaqgVA8TX1C2lKCHDEpUrpXMQQhUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SMqfaErYDiZvPx537cYfFP3ZLPiyMVz3FQhi8wo2i7g=;
	b=ockf8KAFSf6hw0tTVCNkTpaZMhO1EW7wBI7+nng+nI9HU64jaCmghxq4SVfO40lquig1
	 y479bvV3jZY0MPdkLWfVkVNjOtyzXqqi0o2rkFc+upzX+C7UIezMTHkZ/fRNXpzS8p2Kt
	 j+hQMFwYpXAGE9czOr8VM4mEGSatOhKAxTrmIDxR/UIPLkztJr3KUfZea3j3D+1pbgmnO
	 +r7g3wJmAtdVah29qiIifejM6wWap3DZW4vgLWdatPrcKpWb0SmxcqM9nXk/Z1lwDG8Tc
	 eP0IOeUoNj0LOqPfdW44nb6oeKi/6m+GRs7erxeEBTRypIYXn36qNiS1NH0ytvo9hRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=mERPPNrD;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C56F606A333
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C56F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=mERPPNrD
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3695395f8f.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736507; x=1797341307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SMqfaErYDiZvPx537cYfFP3ZLPiyMVz3FQhi8wo2i7g=;
        b=mERPPNrD3exJLE6eAnDZH3qihcklHlaYLu6NKSkf4NnB1vmHQsJ0YoaiBZ6lwkt13P
         cjRoyCipWCTPhey6Nzlx6UTsccl1eOwKu/gzNoFrq8HSAoY2SY6Ac85/4+8/wli+lHUI
         hZk2eKEUvQb5uB1K4L/TN5MVPNu+8d+lOGOK4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736507; x=1797341307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SMqfaErYDiZvPx537cYfFP3ZLPiyMVz3FQhi8wo2i7g=;
        b=p3gVIlC1GIQ1B+S9bXHrNl4XMxZGCntbjXmTBuVdoin5Y+O8vX8jMsGkklSKYVgDum
         eUK8OiAtkUa2kLjNjm3P7UPTber6zPdgFGidGsowyj2+Um5XVZBHJcQ4Y5oD4yN7ImSC
         AmnLEB0gL2EoNhQTxzM9BvlC3dCOOtTPEywz6aWIVLB3yyO3LxiyccjA4QjkRjtUeV6t
         8Fgd6S4HSUX035CmjnJXvX8i0I3+q2iBRzkTU7oHO0tFpp+puFcioiT8lswmtKzwwyWG
         ntIYoBKXZvtBKJsRn7ypk3e3F2TMT0i6ZDtr04PHTZ6LNKmdLmX4aLAWbe2Z59cqOJFf
         m+dA==
X-Gm-Message-State: APuU4Z+YVOXoTKRFZHBsl5c7liFDZIsiS/6+5Jf0T7c2WMFDuLloRJEz
	IuOg6bDSLJQdLjT0DUY3/7pYaC1MBd8fhgSqjosyH6QAqft0xuH8m0ImskULLorqwn864WRcVMA
	wmNfiL80=
X-Gm-Gg: AZFdTZc2rgEWt3qQx3UA4fLxUuqSejEzHrdYMQcpi/2RWYiughOKt/MH+BUw77lrAS5
	x9jj7SKG2UeUpnrBQtL73TRT0q3U7BB0Dehi2fLrFqPB5G6qYAPtTHJgoOYGHnQe5hGm4+Dt7EZ
	8bBEZPyYNIzzxnkP3RllBQRXf4J/23FvpITQHBmL3B7SNQ+hTRUafuSVl3P4MVxjDAK0u3ugJkn
	dQOky9pOPt6HKREaV7LkVf56zP242+ZFNQo8jRd9c6pDjeu9QFMTVZJB0B1TRNGgaCXpR+jXTQa
	gHHB6KYvaXhFh7XpDzV4MEQeD1EVLc3weKgDRNdhGJ1dt+OqPz3kMlFhR11hHm12718U8ohN8aA
	e67WHyPjRB9zs9/3Tp+6RDTkJQ5hQJ9/u5EbVgGJsYJ+S+4prwXdZcXjCZT18WkuHPKXRDcvQnf
	W+Oif8rE2Qpa2M/KxFctE70lRwdEJLceU7mdwn1T3Ew1/vIbGHrjqVu0hLI6UMNK9ovvXkTglL9
	6ABIfp2vZhpGkw0MIlccmjKzQfi++SQKbQOpqyWLVKVN+oeQ/yRq38RMLCb8oodlpDy+WNH5BA5
	A+LT4zRuxR4VcvSuPHR+wiWgGjVfCqO3UJ3EjsnIyVhDKRgoaCQKQBcqfVuEqDpEkg==
X-Received: by 2002:a05:600c:3b11:b0:4bb:e1df:7a8c with SMTP id 5b1f17b1804b1-4bbeb8bf3famr300427675e9.8.1796736506856;
        Tue, 08 Dec 2026 05:28:26 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:26 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 6/9] profiles: Set the LE bearer for TMAP, GMAP and RAP
Date: Tue,  8 Dec 2026 14:28:01 +0100
Message-ID: <20261208132804.1892773-7-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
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

