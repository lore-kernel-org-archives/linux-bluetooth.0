Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704935;
	b=X5OnR3B+uWMxf92wD3Xzkd4R6hJ6FbMuR28e8JaIlocesjrpj2Ok8HHFpHfIzu5pky7v
	 lY1V8fZpZODnRJ7jh4LcDpKPl4qnaSPl01xhhFKTcXr93TJR+CdBIKLebfg2Br+rghIXc
	 U3Q0sXFP9VhO9Z6NObxLMEUO7RWD011SXqKfdu4o6p+xv5gs4Ik2SZsHEx7ZUlkMvQcsm
	 X0JIzrkHWIogwJhyYnDYYvut8BUUtRuUny8zp3PB3oDYd2IA0hccGeY4387vxcU14AUUE
	 zmBQU/WQKtT5DpfVF7oK6AgGVa5tztdChtjoPMrw9CvI6CjskHl09RfYHtwSYMSfRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ch39lyl+kOBo4H2NMsxey3C9IMiV2VojV5VZMsj22xQ=;
	b=wr1nnKBaaGWfte9Dp+4aXJuvGS82kZ1/zP7Xf3Z+fQimA/N7K/BVIw2TiuUYW75j4uNC
	 ZkwhM8/PhE8dQleZeRYEbzPnTvi2Axm+vdHfwG82LrChhZYJ2l+dgCoSucutXKSVF1h1V
	 zrr+C2JHQNS7O0mSMMgEoE2kImzDZSTlSuzhXFI5ZivO1+1EVlpkTmVI/I4LLiSXcVB4I
	 tv6guLe7m6cLMoUQdCtkK5OTCSD6AqzS5UjKJvryIUucTkZCaRakjLnWznrL+mJmQQH5L
	 +moj6urlA+l1kIBDPVJlOQNjGbegB30vMcWY7bkfoBWDqbhZ4humDc+Z9l+KHSUDeAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEpxbK+2;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C97606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C97606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kEpxbK+2
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0361b7cfso299593585a.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704933; x=1798309733; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ch39lyl+kOBo4H2NMsxey3C9IMiV2VojV5VZMsj22xQ=;
        b=kEpxbK+2YmTgsasBuYY0ENblRduBXjH0d8J0RuFxLXpAdWBnzWKWqYLApAbEfJCBPr
         i6pWdTvK6GuKKX0tGXRZk8Hagw9yLx8IwnF/t+iy/FHb2UkCEG7Q3FZE2Lr2zj724aGi
         rYKtFhbeJOs+UNLPLwoGl+OsRRk9hTMBkot/qiQEcR7g0qwWvm99UX4OaOzLgz2WofAl
         wyp6OkYGqWvvZlsvkq9uPJc95ReqLzHK8ohl7kOf1KOkrdPFFzUrRYTbCBy40NGATWyY
         DN6NClmmKZ6vBFRYK1IniU6OE5NtNzbCS8ZHkY+imrqyRdu+PL1YyxT+UBhnxHB/dvNi
         pJqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704933; x=1798309733;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ch39lyl+kOBo4H2NMsxey3C9IMiV2VojV5VZMsj22xQ=;
        b=lnCdQa3wQKB/wVKSX5B9FSIg90irWYp5BMPd1KtHB7Dl50BrxYdiVUV+KmAwT+XJYU
         RLSqo7DNPlT+CEYO5M0vSNGLvEHVs4ub+gPJ+prtU4NkXHayZ9apDoltZvjqdv0c9b/x
         +BFFSLRKmJjhw4vBqDLXGIh2IVgVYxb8LGj61buXlAgXNLwaIoDNUgpnm6O/WFi3eI8E
         OJaYDZzeCeiL18SUHe+irRHkCRzOaWY+kdHMnPmUF3ov2ddwBUpZw1GzEFhj6EUW5ZtE
         OEOTWDJTNRvgiuIoneVe/SvfNsGxjOYtDWchbuS4p7bmdjpLF9o4WCdjOoRIWcRlF/sq
         kNWw==
X-Gm-Message-State: AB4q+uF/kod7J14BePBXkp/V59AOX8eVqvN3zXFmona5/QYtfz1VASXL
	cFyXS0Pi2ksowqT/McSxKmt7ZDah9aQvlqZBFk+hCCF13UEktNB+rADjKWxy7jLA
X-Gm-Gg: AZFdTZfsF0eAnYFktCJBMbaziX8fpQaL1rPD6qUNtsUZ4bDiPnpXOzrXM6rDIy7pf8I
	f6ggFvCYhTO3YYO6aTFJImaRFZg225BBWgFKuH2OuQPjz/KTDMlXTbfY/G97pQg9MJAjnkdimNq
	YoyKu3B43VT/jxkwCrsv5mFdXhjw+/FaoQZ+y6beRHGl3uryrQ3NJHma3wjxpG/7w8vAj2E57GN
	szqAJQbWnGfsMiNy+cPffqpoWMNrRtvQjLrTAp5raQfSHzuFXF9tRtvhvohcsVEalQw5dAD9bwX
	xxmKMY+R3tZECTvX6vYTfAZqVwSjVz8OC4XqPhJNLjaAjmEkSdGZbNjiIQwXIXo6/zuDhAtB7gE
	W9U8PQqTWaHTisLEyuC/HP8SS1yLPPAX0yTux7UXZYXUlQgs0YeJdkRX28PllIyE+M12skT1K+b
	fShSKBVURcU9ehnf3q6jc5pcAnjEvqDOu7gpiaIcEjplsg55o2WBHqXN9jIEUIEMfsb1RNIkzaw
	JWhdHDmSH755Zib4uEsVa4wBkhAUy/WdKjdZPUnifh4mFjFVFeWPzAoQ+CUEwpimCvoI+PSG8V/
	9NR3BaK7zA==
X-Received: by 2002:a05:620a:4453:b0:94f:9842:1cfc with SMTP id af79cd13be357-951da7df96cmr451524085a.8.1797704933560;
        Sat, 19 Dec 2026 10:28:53 -0800 (PST)
Received: from [172.17.0.2] ([172.210.229.58])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7f8dsm174025985a.28.2026.12.19.10.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:28:53 -0800 (PST)
Message-ID: <6b26cce5.3cec8c74.496de.5c17@mx.google.com>
Date: Sat, 19 Dec 2026 10:28:53 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3133510875417683515=="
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
To: linux-bluetooth@vger.kernel.org, zong.carry@gmail.com
Subject: RE: [bluetooth-next] Bluetooth: 6lowpan: wait for RCU readers before freeing channel on close
In-Reply-To: <20261219163935.127913-1-zong.carry@gmail.com>
References: <20261219163935.127913-1-zong.carry@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3133510875417683515==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248980/

---Test result---

Test Summary:
CheckPatch                    PASS      1.83 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.16 seconds
GitLint                       FAIL      0.47 seconds
SubjectPrefix                 PASS      0.14 seconds
BuildKernel                   PASS      20.05 seconds
CheckAllWarning               PASS      22.53 seconds
CheckSparse                   PASS      24.65 seconds
BuildKernel32                 PASS      20.39 seconds
CheckKernelLLVM               PASS      20.80 seconds
TestRunnerSetup               PASS      445.72 seconds
TestRunner_6lowpan-tester     PASS      6.68 seconds
IncrementalBuild              PASS      18.94 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[bluetooth-next] Bluetooth: 6lowpan: wait for RCU readers before freeing channel on close

1: T1 Title exceeds max length (89>80): "[bluetooth-next] Bluetooth: 6lowpan: wait for RCU readers before freeing channel on close"


https://github.com/bluez/bluetooth-next/pull/1420

---
Regards,
Linux Bluetooth


--===============3133510875417683515==--
