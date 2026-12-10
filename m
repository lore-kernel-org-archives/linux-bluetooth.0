Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937139;
	b=Bdr072kj6EJu3nI0pT1Qm0dJaG8sAOXmOv0FPoCufbKLFFkGLrEe9gi4pPRSFp+Mk4uV
	 GhUD/fAL7Ros0TEOCTTp94vh7CVEwpwqmf6meIIeI0lSTR0TjILqnHqVLeULAZpaxqkV1
	 /nuoxj2TMzYeyLWViczDPt2+jOJZVrTEqdlOP6H3s7CLvrrc8uWXd7b2QkNF+VSq9vfHz
	 ZpRzHDjZ5fI3rbzUtxVUatYbz4q5eEpR7bIFlBib7gOgMmvpRCue3hgTFR4p/MaUvxb/N
	 CinQGOsSmmbjk7aKZn1hhVIB0DlfvJc/mlDXWKM0eY4Z7VPsSMEbocDRWmE6aBp7oCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
	b=KOtPRURBbiAMyNUelHkfgxAyXPWlHYg01VKe3gxEUwjeG6nUYgmMrP3qraALC564lJb5
	 qjeaMCV5ooTUmR1LuNpLrzWNL5lTU5A8YUuJWE6+AIdmBQ4dx/7duaFG0RemKphr0Agia
	 IHo1gwZmwO4JzFjfnFQWTf8PQ5p4fnlhot68cl+rTOBNXbBHK1WdSkvv0uyLRcLYDBkEo
	 V5DIqBkLjTPUyP4V3QfpBuktuO0BHymhJ2TWJdNFSPgHYQFwkx/cNtzXVdOOYavOlmED6
	 Ov2wMMS4BaWFwoW+YzMbcjUvmMVyMr5/9SuH90PpvJ4bCToMMozHhYNscd3U5vtwu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sW2K5Nhi;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E11606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sW2K5Nhi
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f034f191cbso150842e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937138; x=1797541938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=sW2K5Nhibm+ODhwOCMjPNtVobpxlm7Owh2vHsvheYcGKfslf+sLH4DRkBb7tKDNUDe
         GN8ESA8cBIN06L9OIQgGo4/piY+GoG+LqCxKHUpvM98/FsUqrrhcDo0BT7DvvIOk1x04
         /sHyo17edSdvMNgr8uvuO+EMdumow1LM/L4C4+VHWsrvElWy4D9azFfcelew6G2af8MZ
         KaRmykLGpO8YX2uypiXrmA0/ruqudLlINxCqOrWbZ67Bsc0SdzBzhg/0aRO/n6LFrF9z
         4+SZT2D4Jlwomv2KnRvoi56bsRmaJzyCVpCqWofSfSXejqDPN5jWZGwylmE2QJrnm4zp
         jxXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937138; x=1797541938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=fU/NvEnG6ub7egA2qYEWNADBICuAfE4hsXWb8zXAV43dKo+OrtzoaRmXUwqxep2x60
         nkq0fOgPKLmU+UQGo+fAzA/BZIBYZeKada5w8s1B2I5eV46HbHbsPNT1abK61eMdQlWM
         q2fduVYt+o+sT3JbHLYCZoClu+D7/BM6q7D9A7+zphWounObEKfypd6Rs1ydAyci1R+5
         HC76rriJ24V9cJuTe9EQqjFyAAIvPpc+qjH2U8420awz5lg7PvLMRf1QQ4zzRRQp1drK
         q1eq0fZPEpdqeraq7R95klbQHvOMieEL+7JfSXbLGKxsYj0f9+0l82Q3xG3I+DOJFVdk
         tDzg==
X-Gm-Message-State: AB4q+uHh72YVj+x/AnWKeDLYuDa+23T+kfcAdO5/RXSAhYUXxQ6f2ntA
	PyXaJnA80suJ/hgJeGoWQAx6sl4oxTVGbFrroSN70noDJYy4HjBZr8IYbFGiup3z
X-Gm-Gg: AZFdTZekhT5ZTFvUZnPXNxXkLpzhlHG2FuaUVimOJADX5i1qJ5JQezNV53uuDmllu1m
	R11iOZFp8HMHhxdJkzCe50yBZC6dCaqelqs/egzxe+bfg7rbpMPDeWGV32GAMriZE9B7gNW4HEo
	0uOi32Yg2kD6FfgApE8WeCGbTGhAVvYaS2klswA+LU7k9JJrKY7SoRLJ5vimQ0xUP5eQt/AarhH
	eYtbazamL6xiLijnP63SbRbnFQaYA68x/DqA8MrxJE/zWjYNJpg56QsEO/dbqiFVkK4uDc+FuYv
	028X/qPbff1IaXfKaND2QGAAQ8198oepB/Gkh0RhJzluhYeEXywAKZZ8d8hvKAFulQqS+rwL9W4
	uAWSe9gP4Ajdk51/vv/5FqMMJRN1KD50lzzbTQp5qMiY0KL/1FCvoOl9sNJXG+FdaJsGY+Ho9NT
	F6xn5tJgjW0BWXUoPPrCegoMhLpjSEqDKzOPVqIXUSixhJUgOEAMDAMNc/0zU2BgJEOp7xjIMrj
	t7XzQYcI9fy0J7uzuUMLqJ7lYLUuZ+ycBqeTp40E6M671nhWrZacZzFu9ZHBR3gVt8xfH5rUPxD
	hCDg8FEYqdvoy1K2+NYKNh5IJTWwOOiQ/7roSVVti8I/kDhi0zslHpiYIYIC/JSMCFe8ZoCSm3O
	HPmsNABMpfzBgBjnpcvOe4N4TdxYap4JJzII0OHPnNbCOUHEZ/xCP81s=
X-Received: by 2002:a05:6122:80a7:b0:5f0:4596:8a50 with SMTP id 71dfb90a1353d-5f067fa5773mr246545e0c.5.1796937138067;
        Thu, 10 Dec 2026 13:12:18 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.17
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:17 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 24/39] doc/functional-hog: Document idle test case
Date: Thu, 10 Dec 2026 16:11:32 -0500
Message-ID: <20261210211148.3821870-25-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Describe a HoG device staying connected while idle, its reports being
received once it is used again.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index fd5bf2ecfa81..80a2e968fb7f 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -270,3 +270,23 @@ test_hog_discovery
 :Notes: Checks discovery and HID traffic run at the same time, without
 	the connection to the HID device being dropped or its reports
 	lost.
+
+test_hog_idle
+-------------
+
+:Setup: As for test_hog[no-sci].
+
+:Steps:
+	1. As steps 1 to 7 of test_hog[no-sci].
+	2. Wait 10 seconds, the HID device having nothing to report.
+	3. host0: ``info <host1 bdaddr>``.
+	4. host1 notifies the same reports again.
+
+:Expected:
+	1. As for test_hog[no-sci].
+	2. ``Connected: yes``.
+	3. Each report is notified to host0, in order.
+
+:Notes: Checks an idle HID device stays connected and its reports are
+	still received once it is used again, e.g. a keyboard nobody types
+	on for a while.
-- 
2.56.1

