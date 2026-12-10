Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921420;
	b=gVdXRuwnIba9DWH44odArAatSBAkOC/eUy+7mwMlm56nh15IR6SQNC6v9kn+ZMyNQbbV
	 spIk4mDaxAy14e4piugkBKGCI8Euejd4/6++tm8s5K/SsfR9zuzUYh1Uw1ZTVbA0UQpGq
	 rMkl4zw4eS3ucdUc90KE4kXe8BTLaPW5uZRFxOvjSPEwUffx2TZyCsY89ffbhvRlawRrk
	 eoymhzec4XPKwIxUQPVIu8AFUmRiHgI6EJWQ7hdXd4NzhbqOd5ZRSpUaLEM/xciBUn993
	 GNCv/bdJKDojYm2nR9w0HEqfMmTnYQmkOzaiXwh05dLGoGBQaQDDJKpo/fNkMrNRQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
	b=QTNytzfMnES+V9L/PXHliqVoRjZHnFMxYauxfV+ceFoDf4ZxTuN1wNaPbWSj2yFXAEcv
	 UZx94Z+hCY6oRWnvZsvxwtEDqWZk/Z8qCNzdgaPsFT6lX4iGKE7vYhtzE9Y9hyJyU6PfM
	 Feh/EM00knUC332TyGDuDyYZ12Z/U2TXDZSV6BrMDp0mAT0zUaVAytS1JgLuowkGhwvRH
	 RODTqc+DLGRwtlvy/24YXYqK7fCZDt3lrzlTYZfZpSrwRk2S4ujmyTo4QrLtsXEA0cf6m
	 qT9EBbdm66Iz0owmDYuClblJFbbVzAL/3MX5jNXuuyUBRYJ+zttjXj+4UlRvWi9KEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V92Q+a1p;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2CC606A682
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2CC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V92Q+a1p
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so236573241.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921419; x=1797526219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=V92Q+a1pJlQRqeC/d4AxCbob/Nl+ol/7pyBooYLpjfKVuF9JvNBnScqym6hiTxNxXA
         zdWHjXOXxwryLZj5iqCfvCdAnGINk9cXAxgSj9v4UPLzfCZ6PiQRgAJd1Wvw0PlMycdq
         kjpogQcCM3QhEhae7t+jtg9YqFJ/RSUdvdP/EVBSVZB0jNfOJ15G3kmCC/X0D5tWHMf6
         43aJJqs+bGCFxmqT480b6jWvj9+qHvEnsPIvZSW0lGCEwnURiQ2hIN0R43v2yy/WjFST
         89lKm2NS/jXa57O4an4AigKIBhAKEhNdLzro4+e1zAYFNbKpnxUYVxZcTdq3xvLQnyO1
         rdGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921419; x=1797526219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9hUPjpGe1Yu6MSD2rW4ZwC2B/4hoz61fU16NJWcj9wY=;
        b=iCxwQtkhCWk8jhmLhQEnKnYaF7t2re27lQKpkge+mUZe2KEFXJk6W1EK3gfEitRFGf
         Cpl2iLt62iHS/I0DYkYDivKXMJvfhEbf+CHT4KLq/m2BGkzB/KhMZrWzLQC4Zfx+2Kvk
         Oab0ZzaRUL1pMz4v96XurhrAtryM3wSN55Ed2ovy9GFQdJnV72BNwl2gz+hJpk94SWFd
         SIcIsigtKw1M6eyQc3iYdGM0mDAW+NdeyV38VCGw+RlYMjFZ/h7KBSq9x/Le55WXwHBM
         hpWbW8qDTbheB04/7ggLaYynwelaa2gPCUqWScJZcCqtZOv18wSwWRm/CA5AoTg38sWN
         fVFw==
X-Gm-Message-State: AB4q+uHBOFvlfuFFZ06lkbdCvN7OwdwMnwGbpsUfwQebiB2o5ogIbuny
	NUOp6K+DPAcHyk4UJ6h5H48dd31ZT1bFlcalxaepPe62cWmEk2a59xMf7X9oniPR
X-Gm-Gg: AZFdTZdMFkF46imSQXZoM6TcoZxYwOzjI5QNALYqYhzmw1zzKz0F3Ct+yVGpecNKaQN
	pri0q6T02XMIfOSnaefz2Iy+RLwJye4XvXMFKZR5Dg3VphRIpA8+QAkEgUZiC3GYDjxRzdkel8s
	EFzx0L7VSlG5zHB3H4m+wRG4W8FY22Ao6vpruBSDWQyXjC4d/A0YajIAI55PWYVrHPeKnVIp4RK
	FWMUMMUzc1SmprqoHl0ti4Og/X3w2Ba4CaErsufXavABTtSdrXX3odD5k3sX+ANrpTy2T44jL3/
	iXjw2SQQp8AJF/0qG4vR20179ptnw7vvh1JdCIuoEHVfVrtf5StiYmhjDG6zPYkqlyVFYVaeEyx
	UdSBibGiodDm0cn/BOGhb2aYrf/za+uKeVi9eAVQ6/60Y381tQMTjYnj8n3iqDKHxVJCc0N3a/L
	Uj4ZlOsB/cgLVj/CBLjAv7wC7RSP0DRqKZKwQyN/A0mEqSGOtHUJVDwz5NxO4yfcfV6v8YSAXI2
	dS+lH4pcO97sOQIk8ND7aSRLk36VNtVgeCrwIxbP7hZqUU7lBugjJ9rQYSZNZyb8NIQncmWUrBk
	YVThks6W0mlYK8oBe1Jwc96hVAhwO/uXm25zi8xolm2pZskEt9w/xM4fAZndv+o/4dP/9m9Dqnp
	bCP1TvjCqGgFN7ZSF80JT0L/olvtaatyQVEJmcDeIVBzghYd013mfZLk=
X-Received: by 2002:a05:6102:a245:b0:7cc:2712:cafb with SMTP id ada2fe7eead31-7db48e9a36emr2944303137.15.1796921419280;
        Thu, 10 Dec 2026 08:50:19 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.18
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:18 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 06/39] emulator: Report only devices with Inquiry Scan enabled
Date: Thu, 10 Dec 2026 11:49:30 -0500
Message-ID: <20261210165003.3579200-7-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

inquiry_callback checked the Page Scan bit (0x02) of Scan Enable rather
than the Inquiry Scan bit (0x01), so a device that was connectable but
not discoverable was still reported in inquiry results.

Fixes: d5be1cc111dd ("emulator: Add initial version of new emulator")
Assisted-by: OpenCode:claude-opus-5.5
---
 emulator/btdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/emulator/btdev.c b/emulator/btdev.c
index 7c630718013d..58c4eb722fa2 100644
--- a/emulator/btdev.c
+++ b/emulator/btdev.c
@@ -1041,7 +1041,7 @@ static bool inquiry_callback(void *user_data)
 		if (!btdev_list[i] || btdev_list[i] == btdev)
 			continue;
 
-		if (!(btdev_list[i]->scan_enable & 0x02))
+		if (!(btdev_list[i]->scan_enable & 0x01))
 			continue;
 
 		if (btdev->inquiry_mode == 0x02 &&
-- 
2.56.1

