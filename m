Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921417;
	b=mgB79wLuK/fgpIoTVdGVW7a1zLzCwKoKS3uDLwwEiJVWeb9GR1PmV/da+mvht+nK9fF/
	 3oZotYZFlgQcOdGuWeE+0UmTgq09zgdu7G0El4pqHuYFbAeskX9zz69iQbAqsU1ZWzbQq
	 oQSNQT80H12EozGLB9lh99hLXOa1/oLSiHzH1MC6SyuKPrP3u52Dxy+8eo8n/PMcBGK69
	 9+C6by1Db8CwEe/5puCgtehMK1yWrEiKdV+I2uc2U9ndQRV51sHQcMOOjoUAbO4vsigaq
	 4N65ywL6RkQ2xAjaI6DhqnBWSztxoOV7igU1M9oTaHaRTfC0pLPl/kaBV66ktmbzkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
	b=D6+nLlAt4iulgPJ3im4apiyb60qGMCXdkENxyR5Vyz64M5j1eF21kAPbOGFXQaARa7K+
	 0wYu+nUhRd/sKPneofAzvTuS1WztZGGDHXnNrNaPmS0TL17n0g4AYmNAq5tlAwM8jilNz
	 tM1K30FwtGqywrhr10xpPBXZ4BELCWTeR3KANY1BZKW3im9zExUBwY1O2Qn3kL0+a3FkL
	 OOLFdZ2iJvOnJRtrbyJAOjR2uRE65HQokRs3fLssHOoDMqxUywAGootTu9WttNFgXroYY
	 j1F7FkoQXy9YMZceVmKBuOOG7w/L6uYxw5ZL9R0WHQozYTmgTVZ6I8HFZ+b9WfIG/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpdPrUph;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E96C606A680
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E96C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpdPrUph
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso240516241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921416; x=1797526216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=gpdPrUphtx4lde+gN/g2H8kf+hJRMF5UkkNDQhx4XHk8hLflljIMBIIa9uAqxO8Ip/
         xQgyeL7BfDpBEPy85kuM0H9YZ9qrmMS2rfDc9oBp2euWw3kTyG80lBQ9yHFv4RvcqckP
         hWrG0+gVvypz8ocRTUvkS55L2IqKMXOfFmvj7Hy93yjV5U+Vu4vxjUt/V9k2l3tp7qDr
         HkcJXRJFZCFFpdCNSeBPfVyD9I3g14osW6n6iEIG+VPNl+hFdTkTXPAiGUtR7M3kGp43
         SqeQoG+1dSFxro/wTSINQuh17KXAIuYtBgo7+oGeviuE3cfAZtfMoZS8rqaD3cmEgwMO
         fOaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921416; x=1797526216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=o91rdHcn5jSVNVZEhwJPP1zgSD6fv+pqM+FEy3+MTjPHDs5CD4c/IHt5tOBhXbJD82
         iRHbar7agoCAppXs1OI49UZ0a83N1Sdqt8NGDKfpVZdFE4SF0TUpgFV6LNCXGO3ygkJD
         +gLI+74vbyZNM6oKZ4zbjkfB5ls698OkQDpZMlDdP9vNxa2/IHOJW2el42coLIuCgYmk
         0xrC9PNMoHbF0uEYSjtdrPSCxbSBkvjJi0zcq8iDqCXVkAJ5k/2CTr9liJnUuJb3fUww
         cFrGT3VFYXPOzWBqZYxP2TqbX51VYJxPXcz7Eb6pILbDI8W2xJZbg/pjyiJfhE9SVoeF
         PWtw==
X-Gm-Message-State: AB4q+uH6dVawd1TTnUNJcuwAD5Aubd9BMcDAR1f8vfM9YOHH7SoVoDXD
	r93JO3IJ4ij3oRzPYq1b1xIAonS0VR3gAhA4KKldHkqRx8abY/nItJrjJZYlRfyZ
X-Gm-Gg: AZFdTZcSyBv8BL+5yw+VWOODYy8Xxtg3/2KJJUZ2f3u7T5RY4MsUu4ENU68M/TTmid3
	yGbWf592siLpYwojVx/KaMc5q6J8zyvGzk5z3wWMDVglL7oxXEWj+SVz9LH10hP7FuUsKJ4s2SN
	iHrS4Z9Hay6RdFO6XmuhsdBHwlsdlq4An5XidMrwazeT6KHwwiGRXzNejBYzsWzksk3Esxryu68
	KTiOKPqnHFoIps2XMjQg/bt45ZeQOXCYti0W6QCHlm7cGgnRRqL8zqFY1VzxFWQkIqJECILaJdK
	vG0UUumggka+tKQ4/PPDMZjCTIAdHV3BG1cbAUEA+fES3a2ZYiQsp1DPD1wn3BL5cmNbN/k7vZK
	oJQR8YarHfsry8ribftMoTAkpykryHYBQl5uiy0OoIBs5ODrQWWXGNDu9o/zvLGoVBDHCZsBoPA
	2bEcpX9cv851cgVUTOFV84Dut4aHD9XmgFFBJNKq8RoFAnZs7dJfnK4cgW1B5j4Xt0Bc3ndckvI
	NrfsQ+zyrrBj8akuM6eeVxgJV0MDdmGt8+Qir6W0D8ksi2W7SFpYvhXFEvwHanxx032WzBHs1Sm
	77yefSXUIDsdsDlgtkJWNUj8uL1qEhnLhg3Erv4jHrOnjXfK630w/leZPgL3rQNKey7ULYhDiX6
	RK7BbPIOqVqp226IV2M43giwmUbMLzPja+H/LHSaoPjCiTCqPv4XiO4w=
X-Received: by 2002:a05:6102:5088:b0:7cb:bbcc:e52 with SMTP id ada2fe7eead31-7db48870e0fmr3614572137.0.1796921415873;
        Thu, 10 Dec 2026 08:50:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 02/39] doc/functional-testing: Reference functional-gap
Date: Thu, 10 Dec 2026 11:49:26 -0500
Message-ID: <20261210165003.3579200-3-luiz.dentz@gmail.com>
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

List functional-gap(7) along with the other profile documents.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-testing.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/functional-testing.rst b/doc/functional-testing.rst
index 371258261fa5..5ac8e982dfd4 100644
--- a/doc/functional-testing.rst
+++ b/doc/functional-testing.rst
@@ -16,6 +16,7 @@ are documented separately:
 - **functional-avrcp(7)**: `test/functional/test_avrcp.py`
 - **functional-bap(7)**: `test/functional/test_bap.py`
 - **functional-bearer(7)**: `test/functional/test_bearer.py`
+- **functional-gap(7)**: `test/functional/test_gap.py`
 - **functional-hog(7)**: `test/functional/test_hog.py`
 - **functional-mpris-proxy(7)**: `test/functional/test_mpris_proxy.py`
 - **functional-obex(7)**: `test/functional/test_obex.py`
-- 
2.56.1

