Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404945;
	b=D7/CDFUh2ifA6swswxld3ee3189C/rcvO69lLsU03LsTZFLxJHyOoKofWWD022cLlr6r
	 CUUUIfktt8NTVfGkY8OnGbq56/qgffR5FlPSANA7tqEb43sfCHW7vFScaPZUxdV1FENOC
	 xWW4wOczpI1A/3XGAbFrHqXxQM/RMN85EHlfpqlmbVkdo0HFvHS9MnybMhFuLLjGmxzwA
	 8I4mjLtU1nTPEMqu96d5loZSh2VQfq7Tls3eGyYmbJtA7Z8dpfvCO/QDrJC2NCGN3Su3m
	 vCdp4EaiInKw67vZXF1iYRcj8b3Uppoh8NhrYqCLZOahVO9mvWim1qh43VUmr5HWkbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HMtACzeyjXr/xl0vzBlU3gXC93Ut2+KloX/V4Csz95M=;
	b=QJ7IGCgJ31Z+h5f6Yc7C5fJxXajlhc1edf+2I8I1BJViWDFzw2LEbryeZj17aCaMcmm0
	 pZFUVUBs6YykckRkn09xpcO3+4UCcSQqD4BI0wdkjt21Ykfb85EVOawWhcqcR8+//jTpN
	 TFYC6mr46gW0Q+ezgDYnC0fwsbJFu6w2Nwy3pTAN1jvRs4YxAjW2G/zn4xp1qfCibHC+K
	 AWDIfQa9CkhMab8p2/pkYJNhZgOPdMNcc/fHfKMX4wmX67G0fUDNc/ANUyo4kRfoj4N1F
	 VI4Fra8sOVItIAN87XXTNdycMBjX2nUf+CJVSdjcgGhzby+BcYtS0lVjIlipfl4futQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV0paMPM;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81C3606A330
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 17:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81C3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vV0paMPM
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d2dcbb905so11248071cf.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 09:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404944; x=1797009744; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HMtACzeyjXr/xl0vzBlU3gXC93Ut2+KloX/V4Csz95M=;
        b=vV0paMPMuaEQ7Rxu6l/Wopu5wiX1UWznwzJf3ufzm70y6Zznf3uijx1iJKK56YK5Vw
         eOMafW9N8mkcj3bHoRLQlrVJMJY++ooDUaficOm7zDNFwBJDrKCkWE1ydy/j2D+orNZ6
         G6iBndqf1kt3myRlnFTZ73dfNjX3AUxiQw7ThMtSiFFqKFzclUi9CzpFIC6ti+g+j9V3
         XS+b4x1gJR2VSS+q5OofkJoE28jJlvhllXgdH6yYuBezpJcWVqvCEe8jqgOLsmmzt35X
         2GRWIg7oVHD+tZtFw3qa/uQ/iTpqvSTNwEI1w3Q6TKW93do2nFJeQIsdSi1cJcsFjQt8
         bS8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404944; x=1797009744;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HMtACzeyjXr/xl0vzBlU3gXC93Ut2+KloX/V4Csz95M=;
        b=u5kFns8pGhD7mMoWUzbI8WLBPeCEK6bjzyX/XdRnmxP35JGkZ4dSv9BfOn8Ym/R0j+
         W7epoxtnoPpkixExueEuRWnX3gROLEvGVMjkJSEKm9VXdN0ELwDRjaHRgZpY9JAxPCv9
         SnWSMnlOVp2DZ/R+gT9RHeYfkMJw8+6TsL4xi7BHxvqvLTb/aOHgA7zldrWBWvy8VCZw
         VdhY6uy6pcR/6zmnqYjLh3Xb8XMt9ZByd3Wsdn+jTXTYHcIkkmUxoI/B2Vi23u8nhUvV
         zv/SCieGogdEeXiojyAldR/GcCYqFzPW9ECA1BvRB9BGialpZJYm4B5wfj4ZO+20/dzt
         xy/g==
X-Gm-Message-State: APuU4Z8rymU7B43F672796ezYx9Myyf3ma67ISQ6RCyhXFRrd+92bjwg
	WMy4Rt27b/SZx0KGB2ML8mNAMARe+Jkit96S1V0b/7s6u4Udhw40dBIw6+0ErA==
X-Gm-Gg: AZFdTZczVf3jI9hxpx6Si9h9Lz7s2XY/AXtf+Kt6NjioVrDJoE4nGtvMivy9fdp/xql
	bWxaDllnxkOk85jdTdn9TvCSUY+Y52kmSY9MwNoW2BKrqgFAF4a/+vpvdQZYPf8cNJMoF2B69PU
	X0LOSgugv5a8xyF8VIWIOSHoAKLsV3EWBOKndOJ7uZMvFby0CZiP62UGP0PXTbxOgMVN5Q/JSaf
	zgJrzObUbZarV0ECcobdq84zlQYse/eniPc4MXf1uDXzwceY2LYsX1a9GuUJydhoiA6cNV2R5YN
	/FC3oUZvaF04qc9LZEYJRoppW4lri+gBuTCFTbheJPHpfs/31b630iqZFo26O3rEew7gWlDHj/X
	72SB3tf0OPQ8ZH9QEPWkBJJLDTdBTmj8OeOlLIuZsr6ePD21CJH/fJXhEghUMKOwWbduXG58Jzk
	TsO7s/dKfcySJqydftKhV6LT9PhnzIGIr5CZ1dsO01mh4qQnuYkdDwdGu+RxCTr225ZPfh3NaST
	wkcLOT8iP7t0qpGtf+MGoRZ+PwRNLgKljOQBG8lV3fSE3WJQDtCEzKJ/h0DQkQA
X-Received: by 2002:a05:622a:2513:b0:55d:3721:8732 with SMTP id d75a77b69052e-55e38d64c70mr41700191cf.35.1796404943913;
        Fri, 04 Dec 2026 09:22:23 -0800 (PST)
Received: from [172.17.0.2] ([57.151.122.161])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36669bc4sm25510441cf.19.2026.12.04.09.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:22:23 -0800 (PST)
Message-ID: <6b12f6cf.0889662c.14a5bf.81d4@mx.google.com>
Date: Fri, 04 Dec 2026 09:22:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0165494414434467249=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, jakob1379@gmail.com
Subject: RE: [BlueZ] avdtp: Fix rejected Close dropping A2DP
In-Reply-To: <20261204080044.4151850-1-jakob1379@gmail.com>
References: <20261204080044.4151850-1-jakob1379@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0165494414434467249==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231686/

---Test result---

Test Summary:
CheckPatch                    PASS      0.49 seconds
GitLint                       PASS      0.33 seconds
BuildEll                      PASS      20.37 seconds
BluezMake                     PASS      310.60 seconds
MakeCheck                     PASS      3.61 seconds
MakeDistcheck                 PASS      148.57 seconds
CheckValgrind                 PASS      161.04 seconds
CheckSmatch                   PASS      320.76 seconds
bluezmakeextell               PASS      107.67 seconds
TestFunctional                PASS      1271.55 seconds
IncrementalBuild              PASS      318.99 seconds
ScanBuild                     PASS      1220.03 seconds



https://github.com/bluez/bluez/pull/2979

---
Regards,
Linux Bluetooth


--===============0165494414434467249==--
