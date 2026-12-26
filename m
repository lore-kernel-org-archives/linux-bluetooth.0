Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270705;
	b=dEgpqZp59WD5Wclv+YV1IUUf0+Jzm6fzJIc8f1CDQIhaLfGZmTpOBTNFqqMR+ztJPoys
	 MtRk4uGWJLUlCzuWJp3yHT+oHgQPhI7JaadHrvtBVIjjTJRvrAWVPjejltT+Gt4+8ToBf
	 Nx0SYKwhbFddWDz0o4iYTk8z84n6Sj6RWQ8xFUvZ1re7zQOkArxR5lAnx9aHsPWEARxn9
	 sLWqA0wZgUYj08hgkIjURJctQ8VQ4hVwk06OwOPaR6mpGKrXr6QF3xTZsQaJLwpN16Af7
	 gSosE4BlAVGANbsybVYf6XidTa3NqATCQsEqxXYGkLi6AG8zc8fCvgfxgOkIyD9NsEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/O4yQPnGKkvpTfVvbydllCq8Ou0+zoYLJ+uQTFhM/LY=;
	b=dNWMClJPrJWXWoiY2mOW8YcrfqfjGCrsOtyFVl1KB4ZV4qUNFfiT9ce75VXgWgd86pOx
	 rZ/31lFZMdEatNGvOAsKBKzqtAFIoI4BcvHeTUOhhTNpmZP6eZMk7jEVBvqH6LeDeYhJH
	 0vxml/rEcYCBRKaXq15AOW4P7XnrX5vb7lhVFqFoiRkwrIyYSvjxTmmODD3yNK70Pt5xR
	 9je364mCQJg2y0MBG8WDZ5saapZlZ/CfOCD/PUBUmV1L1TKhJFxOm/rhrDA16InP59U7/
	 fy3iiFHmVbGfZH8vQ4ljrrK1AZWkk7oYu7f7bOI6ftsaWnQjoR8K8Qg0oOYavmFIcnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v82oyq4m;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9FC606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 07:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v82oyq4m
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so4244055c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 23:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270704; x=1798875504; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/O4yQPnGKkvpTfVvbydllCq8Ou0+zoYLJ+uQTFhM/LY=;
        b=v82oyq4mQYzEuwUK9QVMieIlyaxyCcs5TLy2E1gGy1VbGxS3vSUBEKxbaRWMutrWom
         upGIamiFKqzwRmXDMBVtfNX1mZTfYXq3Ws3fi9wL5FPkg4QXCPlylvxpyemKcjWFlo+h
         +MChei7sGIegxfwPE7oBtanpYj3YL2eismX5WMGU3w9E+dEdtAO+Ogywb1LgF/bcxNpj
         exDX15T+0/0gstO446NOBz0oHmGRyNa0GrUZCFfhYWWrgZwarVu6qjx4DpnlZ36/Wm7K
         kDfYkD3QBusRtwYLqdjERZMxzx7CZTE+1ikEwNCuSegEgUyB4tiRThC7956C9faRLjuR
         8dFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270704; x=1798875504;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/O4yQPnGKkvpTfVvbydllCq8Ou0+zoYLJ+uQTFhM/LY=;
        b=M2fZT+a/BMUJPCqDUeE+JkMabMy420iiVziKKk+Tg8P+ZY9dOzwLqhpuBw18xOcLjU
         dvjwMkyNAeBCZZXe+/HkTmiS5NNdLnI/7Ru6eNLexRFDIDZL7RDb+aB5lTE8fIfNbcyt
         67FYUFxKyO3lbecmY8zrTiPUuQR7h5B/EgevwY706CmzenCAK2DO72v3UTUsT/cDdGD/
         OYt42uduMIFbDSWDYJlpFqiAui1dqcS3sZtuULK/OSKguR96hpWIiJlO8IvrWJQW2HL9
         Csrm9ToBOgBouxrGrlNdEMhGkQM1pPDQeIkMRPPxFQMIFdE8VfhbjdbSvEcC9nhhnyg8
         ekvg==
X-Gm-Message-State: AB4q+uE1Hegf3qtJiz9k5qsYohoMMMHkWSBdvGEA3tz0Y/i+nrHh3BRi
	Sl5639xCfUIsQqm8FCkMJc0mPSdUth5bxVo9dK4ktw5gQ5TS+/qbIxVXbB0wbA==
X-Gm-Gg: AZFdTZd3TvygDizvriYrJ/xKUOIzcFJaSa263Arr8nwyhkr7+77Vif3RCHSDZy/K9ji
	cNVpBkkGxh6533kS7O2qn6ivhqq8VY1xO9TnmnVytLe6eZ6+NDXdp7LLZQfbilFxbACFSVzBpXL
	WJtDbKkLK+d6oahcMg++YleoibcDJuH0rh6jmcPCWZ2ETGBhz3TT7ZVswM7pvs2l1buHEaXFjHe
	I6SbmP4jQK1XHuoLgQY/9eJ7XFR0lOA9tDVuf8kUQIe+0zRSXVklA30kC3YtwJGo6M1enP3nmgv
	11fsqCw0fpYbdSQAJ40Ce6+4wByj2UjovZwhPUjTBDhz3AB6OYK66Z4NoPXOeXxbJpDQJ8HE+o3
	cnVf/czzJbrIBQl4XWfxv0qqWqZiDkpSz3zFQlqyi08MDfuxce4q+X/fNXuTm04yPxQ5ntj8ixU
	pn+YHey9RMJj5OmsTg7EIYwDvzItH171DVaOnBsUS5gmbWW5VBjepDqP3WHVWF0duY8PQKKKuKP
	GLmQB72LxqF73YPg7gdYQe3xRQg04hjnTakof6n62yX/rFFlBkRNjo+WOEv74lCScpPzGZMrRBH
	zE/u/XOG
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr12364718c88.2.1798270704208;
        Fri, 25 Dec 2026 23:38:24 -0800 (PST)
Received: from [172.17.0.2] ([20.171.123.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm54241673c88.4.2026.12.25.23.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:38:23 -0800 (PST)
Message-ID: <6b2f6eef.95e27295.342809.5489@mx.google.com>
Date: Fri, 25 Dec 2026 23:38:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1325243284029377674=="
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
To: linux-bluetooth@vger.kernel.org, jason@dickson.st
Subject: RE: [BlueZ,1/2] shared/ad: Fix regression in pattern matching
In-Reply-To: <20261226034234.509114-1-jason@dickson.st>
References: <20261226034234.509114-1-jason@dickson.st>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1325243284029377674==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254038/

---Test result---

Test Summary:
CheckPatch                    PASS      0.96 seconds
GitLint                       PASS      0.52 seconds
BuildEll                      PASS      20.44 seconds
BluezMake                     PASS      322.39 seconds
MakeCheck                     PASS      14.96 seconds
MakeDistcheck                 PASS      151.00 seconds
CheckValgrind                 PASS      377.92 seconds
CheckSmatch                   WARNING   326.30 seconds
bluezmakeextell               PASS      108.59 seconds
TestFunctional                PASS      1866.96 seconds
IncrementalBuild              PASS      335.01 seconds
ScanBuild                     PASS      1244.47 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/adv_monitor.c: note: in included file:./src/shared/mgmt.h:95:25: error: redefinition of unsigned int enum mgmt_io_capabilitysrc/adv_monitor.c: note: in included file:./src/shared/mgmt.h:95:25: error: redefinition of unsigned int enum mgmt_io_capability


https://github.com/bluez/bluez/pull/3102

---
Regards,
Linux Bluetooth


--===============1325243284029377674==--
