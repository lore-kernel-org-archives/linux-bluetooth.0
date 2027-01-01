Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789122;
	b=2z4velu0og+B6WfnWkhGV0leXgDeD1fwrdvGwtzDdhxrYQq32b6lRfun6pf1XUeJdIEp
	 7H+KMeWNvaQCnqIhft0pQRtACNCLthLGIpkmlyJxg4VPIPf8oUmEg01UBb8rV2dPkICNH
	 kl/1q4gp/osGajGi7wHkVaBIFEdDzZ6jQz6v8uUHUBH84rXX8ln1pFbxIHU9wYbihVj6v
	 6c+0KkdjhvRKyRUmf0BF6cYkvwAZg/5bLAGUazFSrCGgV7XYEZZV1LcHb6uUyxK2yH3l6
	 JzT1HJ2Fd7ugRcmfcAxXWGJVWWdXY1FmY9zXvyuVWPvysKMfJMLEqXjq+7RwdGsq29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=uRhcdAUunSX1i+U3F6TikKGrWajZ20YUYUncR52t4s0=;
	b=0XnTuELdr29nohG51ePYwppvCa+czFetjFUIFpEDEDQPlt3JEKL+p+0akowARWCSJkIp
	 frd6kFj2jeNz2NLuxXbh9Wkfm7oPA+ogUn32YJF+W6Z0XS3ctXVeM+OWDq0hbPea8/4/V
	 9d1jhpuDCTP+UXXigAC93G3jya9qFk9Vy1Hykp9pmO/m77TVCGojJxN8tHk5xql2ir/Ta
	 6MRZCYLD0OcIujkysH0oeCjRo0ezCtpK/JIxPWbVpfiR2HujhyocNyIr5CcKF0jTD2Iux
	 uKwj32RF2gYopIUw/CZwQlPnGh1xf7RsNbRdB+wSs/k8xZYcnKRH/Ld0K0X9yjfesVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POnYQ0LU;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE06606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 07:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POnYQ0LU
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6df5e315bd1so10342918eaf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 23:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789121; x=1799393921; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uRhcdAUunSX1i+U3F6TikKGrWajZ20YUYUncR52t4s0=;
        b=POnYQ0LULh2Yko3Q1d7K4zzq6DwLl+zO48D9+ztuPP12BALxZytDJx0FoOZSDP8hvL
         NlxX/UOUhfbObK5Cgj/8qijCqWIizuLFUj7yXSWr8DK3lP5T4eKXXMa88qd5B1sIpNPE
         tlcxk2o4G5F4r50sRBcw1DQCNyWqGlNagexJvQBYtgIpp3EXHkFTD+jDr/c1+kArfyBI
         f5h7PFMdiq429hOWAGSByAquGKS0Bev5h5p8y4CPZgn1RASwPb6fTvflAiztoTH52sfA
         suZZ4QbWlzgloHK7VoQsSPJKQCX2vXjVfVSZvUCQYYITEdegd+HDwDZUx6hCr/YHYKj/
         yuLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789121; x=1799393921;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRhcdAUunSX1i+U3F6TikKGrWajZ20YUYUncR52t4s0=;
        b=BHvlp8nPbZiJFWvYEwPb7uA27Blx130dSk9SgQ4uq+lkGzNMfQxuEFI9SfmT6pGPIU
         7+sm2590PPrA91yaCgTT2jcu8dfzWD/kYwjqmKioBMTvqODGr7egbdV9gFC5JQZeSRLp
         DRylLa1foxKEWdd/80Nn153zq1+fasYrKizCpRKeIhv4ZdmJFK8simR1qWvYII8naeEL
         /TXQv6zzC9gQ6xjBGuF7zXwTS7IUUrk9ooMBbrOHReOE4cEi4Ur9xVmuqpUr3xRMzbf8
         pLRyeyfyUN7pA56MGwuxjzGCxrht08ZnN9CweyK0CbiZQ01bvqvIdYZ4gUhkAXqJsR7g
         gmbg==
X-Gm-Message-State: AB4q+uFVDEpaBERK24QKOeG7Mu0Sktlbmp4zelW7Cs59ZhVvMhbSo+b7
	VW0Tsh22aRV1P7g+Iuoe4Hqs5OqMB02JSAZLxNRV9npxEL5lQyEd5jFES7FGQA==
X-Gm-Gg: AZFdTZe7ELD22rZS0i4NL41/IjWx9n1thjumDgcWcDHhLLot4Drea+FYurUXhzh18bx
	ERrTVt5NT8BKEqm15dNRZxoLnV50gvsJaiCdl46TqnnW6GywpEXq5rmZYH5pLQQHtKJA/xuYoT2
	nTkEn4A/AX2/6d3foLLuVpiH4duB6ry7jV7G7jkuCWb+YWgw7+FNjGB78KDblRxuTcCRHxw6h3g
	twAZArtTGXZEUnT1hlvBNDU2/r6byshahj9jscnODcnoF/ysLNmbj5plCL7ZZqdLguS1wFyvla+
	mCO0Z/yP/GzSNX9yLXWUmuFCsVXCcUGjsPF263zf4jqr396ju/60drDL9k8xmfFYJd8g0DxNg+N
	NsJ5p9Q/VN3Yfcsrk3aQyl6z3+Vy2DLy0xtRX2VM4KGrPb6JXCft56KrQYBRNJ1NaNTrnYlVbhX
	X10pb0NEKsiLkwp4MvEwQEM6AS2zYpzZ9zvprtO4E1+JRa3k5iFbviGI/fZge4DjOrJnQbaaw2c
	PCRN5d9Cs36itWK18yBrQ32oivSDtkuiBgSy2WGbMmfEQ8awBB3TAzmEJ+CLj18YlF/pHTPv5Nm
	HbIKW6zi
X-Received: by 2002:a05:6820:2214:b0:740:f0e5:8a54 with SMTP id 006d021491bc7-740f0e58df6mr20996059eaf.56.1798789121479;
        Thu, 31 Dec 2026 23:38:41 -0800 (PST)
Received: from [172.17.0.2] ([172.171.6.112])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a4bff4esm29098491eaf.10.2026.12.31.23.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:38:40 -0800 (PST)
Message-ID: <6b375800.51100f89.270b6f.2a47@mx.google.com>
Date: Thu, 31 Dec 2026 23:38:40 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3927857121224568517=="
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
To: linux-bluetooth@vger.kernel.org, l1za0.sec@gmail.com
Subject: RE: Bluetooth: ISO: mark new connections as not holding hcon
In-Reply-To: <20270101055137.3792778-1-l1za0.sec@gmail.com>
References: <20270101055137.3792778-1-l1za0.sec@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3927857121224568517==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258186/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.55 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.27 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      24.23 seconds
CheckAllWarning               PASS      27.07 seconds
CheckSparse                   PASS      28.93 seconds
BuildKernel32                 PASS      24.35 seconds
CheckKernelLLVM               PASS      24.06 seconds
TestRunnerSetup               PASS      566.77 seconds
TestRunner_iso-tester         PASS      18.71 seconds
IncrementalBuild              PASS      22.78 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: ISO: mark new connections as not holding hcon
WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
#129: 
Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: fdfde532ab1c ("Bluetooth: ISO: fix refcounting of iso_conn")

total: 0 errors, 1 warnings, 0 checks, 7 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15138845.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1489

---
Regards,
Linux Bluetooth


--===============3927857121224568517==--
