Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101893;
	b=49DUbwaVNr+q0prYwiPhRVt0qdHkKImjAuigRJ/iVvK1w+w29zg5Z75QegxL3RxEcmK9
	 GHh21Q1Yz6ayEvfB2pi4Q3ju2S+Kb7KDlqSePR7Relutcz9mTTMzjIthl2oRdby1wTZll
	 i8GCRjq81S2M/Ea62hEZOJV/2l8b9Ch4C/MNCjOUBK/68+yEXQTUS2fPSYDQ4ViARCEv+
	 jmiEzm6kbYItaS45YwUoT0e1Vq0DEclMXk6uylC4rcsAbsWb+H7xHcuhjN9zWZ7y5SGgu
	 AGR7/kCJ9pvfTWRqJoZ3V/AFnDk9ISqinrSeoBeKxm/VctCDATgcgwiJG970OZJqeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=TfqScNn2Bp82pqiqxhkFYrEoH21qneEXy0X9V4J81u8=;
	b=0WGCV8pZzTY5lqVo/6DFUNQeTz2Dwy0rjTfpW7xMTxbo/iO4Z0DbnZIqpe+OUuPuDAvb
	 y6PseN6DkPUw4TmS2zk+fx0jw3CpraF+aJHA25y4tow2mwKf3gKc4E0FX3n6nXihoTdqC
	 7xelpm1oakKSkX6nLbsZUIXW3zFw0f3WAQNQ2dHGPS77obZQHQLf1LuXf9QqNjRINq+RM
	 /K1kff2tuUwW3UyZ8qcor2hyCEjENA2RRnOV+04spR9fcMlmJvclQgXrtezCTmTxaJGHR
	 KGft1ZQ5Jk1wUhhraw5K1AXszxiQnBB9SjNtPs+2yrJ5T7az0r3Ak92Ij47aHQSyryg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyWnUwzB;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91734606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91734606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyWnUwzB
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5163283eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 00:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101892; x=1798706692; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TfqScNn2Bp82pqiqxhkFYrEoH21qneEXy0X9V4J81u8=;
        b=XyWnUwzB9Mf3Xbk4fNcuM3QqSEBmfrFJH/L0j/31qGCNxvgESQnhQMvqEiNmCc66mj
         ocVsSfib/j4w10IQ+Oi+UWqoH7olk3RoPO0A+g3SawoU2vod4AoSkF2TFg2sJXr2y9Mh
         sQ5a6GJ6qE0yuAc/WI57Jxdyn1249kby+MzyhIXpHtKg3dBwG5127hPyvpSW8D5iylVW
         Wge26PSHqVQXVsO6alE2LBcUxmAMQexHu0H8soeeFc40L/2WLJLzMHRf0/lmjjvmLnFk
         yV8IsuYVoLWNtFzRn4w4jtPBEYlVJErQmVxqMeFp3epgV1GUlknS4caG2GhoG20PKHyR
         uZlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101892; x=1798706692;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TfqScNn2Bp82pqiqxhkFYrEoH21qneEXy0X9V4J81u8=;
        b=tSlgIp/mNkTiq0FE1uPfbJJnASH6UyfHR6ZceP5STIE4EKoZvnudYZTzwTz7aJpwtw
         n95pTbCXFnHVU4dUIGOf/+GrJXMch7H9EsPAPQuNnBK1k644Y8WGY8+OatQZKB5HZ8qV
         UVaAcuQDFqLsOsCX12InaaXk+xvPkhIEcEdbOqZ9YGHSsxjBE41MaNdgmsVcwchAk2TT
         lCLSTJzkQBAXoZL1eD9vLcyzQeazTwFOHNjVxShj2VQLRRy1q0O+9pDui+uHeYs7fcoY
         NhAWQym2J148N3Ir5JfWMfSSPt+Vh2iF9ENBZJYe3M4fnoeiHOBwWWjyl5aIr3/7JgRU
         KK5w==
X-Gm-Message-State: AB4q+uGc0wX2PIUC/IM1pkZpyITWc8Bw9UChv7Pk7tkQVfGpLruzs2Sy
	MZo1avSqh0dKtaD+WufYVgtzfLUVS+2BpgfuD+2nKLJ1DFIFEcAd3se3vl7kUg==
X-Gm-Gg: AZFdTZek9IYXVMA7jiNvIP/ADH7AIk0MTGeIgfFs5lRpZ0q8lnv9tAha7Aauyzc2tNy
	Fh5EB823Bl4OX3UW0Kmw2CwDN5Tl5VOwhS71sn/aOXK1talnWE+v0xNzKr989lDVfbNNm5b1k60
	A2uUNsFZC9b3gCv65E5AaIAv6cpXq1JZ5JrGlLbUDDcKC4lJvj7tca3K82GlN6rcNqBGODKc9Ch
	oX0E08fJZrSManNy0tdpJDUA9gFNILGVbNohOjv0MdTN8XLcZ89sc+Qpsnx9XyZjVjC5i0N9Odl
	2pIQq71r3lweblhDGNZ2MRfG5LaHECKsWBdKWPLGRsL30ssAGPEGyPrzhOE6YEKKzBu93lPj5Aa
	ypUHX+fDXPIfaG3bJvaaWWYCvcrVcfDksEnHPclk/bw9SJ1y49iKxUSrK6u8s+LT5n03R310mYG
	bZNAQ7thRP+oNR8TfuU+24YWg1FCbObSoMKbl3m6r3MZiVSQ18DIIoKh+TbtOqdPezusb8a9y3X
	pp/5Jluua6VKiw/UNHHJSIo+HC1GeguT1Ayq/DoNF8h4jFcW/CJ27EennVLFYqzkf6OsutZrKau
	FZuAupDAj9HI605aqsb7E7ST9RPaaaM=
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr8650619eec.27.1798101891572;
        Thu, 24 Dec 2026 00:44:51 -0800 (PST)
Received: from [172.17.0.2] ([172.182.213.146])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm52420096eec.13.2026.12.24.00.44.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:44:51 -0800 (PST)
Message-ID: <6b2cdb83.66af8bf6.368cbe.2f90@mx.google.com>
Date: Thu, 24 Dec 2026 00:44:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6668326095100109215=="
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
To: linux-bluetooth@vger.kernel.org, alex.zhou@oss.nxp.com
Subject: RE: Bluetooth: btnxpuart: Fix power handling and reopen
In-Reply-To: <20261224031519.1159248-2-alex.zhou@oss.nxp.com>
References: <20261224031519.1159248-2-alex.zhou@oss.nxp.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6668326095100109215==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252754/

---Test result---

Test Summary:
CheckPatch                    PASS      1.44 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.53 seconds
SubjectPrefix                 PASS      0.17 seconds
BuildKernel                   PASS      31.65 seconds
CheckAllWarning               PASS      36.21 seconds
CheckSparse                   PASS      39.18 seconds
BuildKernel32                 PASS      32.16 seconds
CheckKernelLLVM               PASS      35.53 seconds
TestRunnerSetup               PASS      760.52 seconds
IncrementalBuild              PASS      31.06 seconds



https://github.com/bluez/bluetooth-next/pull/1441

---
Regards,
Linux Bluetooth


--===============6668326095100109215==--
