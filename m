Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205877;
	b=da2whfg8Am2vMdoc/yu4ib3vXoF0AaPwb7ZhVnT7p59d3bm7+lOShInbI1q/nnZGOL0k
	 PZu3+j2Hvcgz7+7kUzTgi2XvVjj606YRUbMVC+ArwzwTh+ihjzQl+b7sqnBlKQVDgnrbK
	 yEBTlYM0gag+7Ru+5NSznyWZG4lzHTsYhWp6qHJ1HbTdlb6haNLvOtK/VOtC8H4ZZ51tE
	 UZJm/nmLaETUCeFvNCw8pKzpfMb1XIXlEQjoMflbmXA/Bhvv0+xAHwTUdToMDKZQDM43f
	 ORtEZm5+38dy2U1kMbp7T0Fh6nsHtmsfVVsd03bQzD5Fk2MvhdxVxz/reN4mK7rk99w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HQybJTSRFli9OACe7neBgbvYYqkcLzULPEuv24tucQY=;
	b=xV/hLCBLnPC7vtldcLbrFYqFo2ROnMK6ygpI/hgWwkgeckZWoJt116c4ZW1PmTLuvsdV
	 fS5rtCjL9+QE2+DYcUjbquIRdaPxy1dGuSpLDbX0p+42LSgFE9642bOPkeMxqwC8pHT6D
	 wG1+NmB6KOGb/ZjLBkGwEQk1HFypFDAGA40vmrbedHFaw4rVVvw0XWUG66B9mvIQOmcJ/
	 MB1vHEl2AClJOxX0Kzqzfk8FCGaIyZFw6cR9Lx9Ytb4J5zwBEfQTaDLg8pVgPxFRmEtuc
	 Y+xIUsmOjQ1bj5vFTqniU1pFnVt3StoODpW3KIR54PYmXUqhsz8FyHRkFd4xcAueJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVEQSMgP;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6175606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 23:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6175606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVEQSMgP
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b30ed75a1so1866790eaf.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 15:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797205876; x=1797810676; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HQybJTSRFli9OACe7neBgbvYYqkcLzULPEuv24tucQY=;
        b=FVEQSMgPvZG5zpb3u4C6bRh7IjPngSbuN19tAtQ8OM18m0Eq9TD7F4mY//eatif534
         beXdMw5/A1qiIvchYaZC6H7wsXceXMGsQeqg5vSYfVjXSTNh8hV62Y7C49K5hMeSxuVD
         msCa5aBm+OxJn4bwfzXr/1F2HiKkJpQWre4HC5WjGgzvRTHr6DAJtdlcN5MkWJnW9SAF
         Yge1JMz0jpYQAdyQPDcYhVVAr81Pzlaq8q2YtfXn49K/GHFcg2Rxs1alhctTAyz6V7/4
         ZE7cnrrRxTtT1CXzvrglr58omSIQ5RQvNv8P/jXEKZfeLs5Cengo8jbcTrjWXlEAc4rK
         /kXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797205876; x=1797810676;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HQybJTSRFli9OACe7neBgbvYYqkcLzULPEuv24tucQY=;
        b=shJPu5MP7HxQn+q1Au7UI+hCzn7utUJ/6bvMcj6oQov9yld1nWN+1YWyzOSf0M1Sx2
         DOiQP3U7hLt0lYeUN5KIO+sSsy2E0Dq7HejYc7a2RrgdNJgogTxTquLKjeeFMzVVw7tT
         UbA0P6dkfZnP1EIV4PNr/jy+zGRaRGMIZa1wXoDyW96Dxq4Gn5wjobyrvDeUJwCM04Zk
         d0fEwusTcmwAgAfilB4IXkwYzTMJmkITBWFeWVqULf0AXTRZPgS0j5ikOJiHv4aCT8d2
         I0dolyfqO5M6FTb8CnXtAKbZtk5fO4NBN+5d0zc2q99mRVBhmi0QvfPvGdalRF0uBiTZ
         ccMA==
X-Gm-Message-State: APuU4Z+i6y01VRu4LFcqSFavNu64RbbFhZFGQd757XN466SRySgJeHI+
	WQeZoQ0OMWr8dQUpJYaPVoDLyv6zZy0pe538iqdtwaHo4/UeBA0Ud54TkWDLAw==
X-Gm-Gg: AZFdTZfTi9s6dMfNlPhmTWZOs9gsDILfmtwCrPqg/qoTV+pRphadkKILNJvZCEdfNNB
	cC18rK/Bb6bS2iyid0ZvpA3omIx+C8pnACuVtpRgfOAF8lbIvo6riY3idCtQ5la1YpWc+WGGR6p
	O/zycPVqQiKbuYKTj/PgqLoJJNWxtgHbmxsfYX/NwvFD3EiyWRUUmfG0SawwAO9riQGctD7zFuI
	mK3eJBsBjPeA7gMJaYocEF2d6S9aelFyBYj+SaTOvmmtEy93okLjYu7KgJgLq/S5Qbm7vx3Y5dA
	0Xdyt0+9uxdM/kLJqx+5VBQ59MKGSiRxOdZj2PWBhwNofKNMA5KaszGlmNyhHx8oouTL0e68cDL
	AXCo/pDWx0o+dpK+QTYG6wq5lWajazrWXovUoS1GPdYlX6ffC/6ghstnJlPtsvbRCGNmxeN27QM
	RvRZs035glv3ssZkjysxbGqcIZCWnrLUXQWh4vfYtUrHXKNMnXLGGoc+t/7rMbx9C8xkgsycfn5
	1dV0ErjL7b1vC+C6mhNISmWEoTwvzVYu9adQ14MUhJKIM2QDbq0t8oPlEF0sGTMcQ==
X-Received: by 2002:a05:6820:1889:b0:71a:fe3f:82d9 with SMTP id 006d021491bc7-71c624fd5a7mr3941086eaf.84.1797205875821;
        Sun, 13 Dec 2026 15:51:15 -0800 (PST)
Received: from [172.17.0.2] ([172.134.251.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dcf3db6sm6010382eaf.14.2026.12.13.15.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:51:15 -0800 (PST)
Message-ID: <6b1f2f73.2feceb42.2a8d4a.f4a5@mx.google.com>
Date: Sun, 13 Dec 2026 15:51:15 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2374992498383176409=="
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
To: linux-bluetooth@vger.kernel.org, shindeswapnil028@gmail.com
Subject: RE: [bluetooth-next,v6] Bluetooth: btusb: Fix RTL8723DE warm reboot
In-Reply-To: <20261213210926.10751-1-shindeswapnil028@gmail.com>
References: <20261213210926.10751-1-shindeswapnil028@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2374992498383176409==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1242250/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.55 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.26 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      20.02 seconds
CheckAllWarning               PASS      23.36 seconds
CheckSparse                   PASS      24.42 seconds
BuildKernel32                 PASS      20.70 seconds
CheckKernelLLVM               PASS      20.32 seconds
TestRunnerSetup               PASS      492.24 seconds
IncrementalBuild              PASS      19.16 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[bluetooth-next,v6] Bluetooth: btusb: Fix RTL8723DE warm reboot
WARNING: The commit message has 'stable@', perhaps it also needs a 'Fixes:' tag?

total: 0 errors, 1 warnings, 95 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15086818.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1368

---
Regards,
Linux Bluetooth


--===============2374992498383176409==--
