Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956128;
	b=rNH21NRidY8HMvnoFqszjzqc0Eg0fGTw5ldci3Z1bK9b+hvK1+P0cS+FVX0xzkq1ok+c
	 DLTiMAfF0WboXPII0E0lq8tYpewrPX6SIzClSP1IJqGqNiIo/nHrbjQhIs+AkBAd/Wg4Z
	 nuVGcVGTEn+wFkP5Kq1jf/q+TElb1R8fM5EEIgFRsV0Wg+z1W8TjLLyynK6i5r7SMaAzk
	 TP4V3M6rO4HlZaV5Kx6K5WB9BvootPv7cY8GlbqM+AhWv7KK6BaUVnTVpmh2I2jQDhixa
	 5PacIloQDKaQEbSNSGU+nlvuKOrFFX5tOWyT0f4yw0IA17RQufF6LSDFRCRISqFErRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8KPRGk+YfEcoJPKN5hZUfcjXryq+dB9R2UtWg9b2k40=;
	b=ba7fIdAEEaBdH4y6/kgxXnLLWk5j736ud3JMa6Bd2mWCaAtvKqMejb5rttfzSfEseExe
	 56ltqbbAqcPe+luyipSLTDz24vk19m11ULAfMnwdTlepZzGCa8hWZKpkdwRIWoAMCpm6s
	 /ZvilSDpgLdpCEI1lZU63HpNjPBsvW93SVxBiZ026qyn2zDrE0OtLvXq+7IjIvpyL946l
	 Uqj1RQiC0hDPaHcgGNPVwBxIH25Fs081uWQEzcunFDHTNxLGX9RvN+Wfc3iAjfzJPhkmd
	 uJrxR+C9Ld8an+RWEZHy43Q2JcPdQouGNpztoWdRxi/yGyYjcJLfs964iaGROdTT4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQBxZPsZ;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FFB606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41FFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQBxZPsZ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b439e37813so74944a91.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956127; x=1797560927; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8KPRGk+YfEcoJPKN5hZUfcjXryq+dB9R2UtWg9b2k40=;
        b=iQBxZPsZDy8KyYEa+WrZ+mUHVcWJ/Wgk+MJ2BqVIpYrN/lUYHMpD1/7sNjqkNQnkON
         8krt+AdmmaZxBzM6bRmui+6JcE5t0g7LqPif/GYQRrkBj53b/zByCo71VabWGBA2+7hA
         Y+AzmB5Wq/MQVp7T9ZTmGT4kBgfE9nvKXVp2Hnll8P54UGWFcEV2/waPQzNee4wHoedR
         CE3oS2DWWqbpvu5A5Mzz3LfKEm2wCK/p+0efxd8eIl2BMiXA70VgBr4/FsL7zT63VQF0
         L+7l+FJbq5HdYC9YcbPeuPR7ojXihb2h+SPU1Ydpx0riiPh8cYMc9eLQQDq9X5u2KYwl
         Lbwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956127; x=1797560927;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8KPRGk+YfEcoJPKN5hZUfcjXryq+dB9R2UtWg9b2k40=;
        b=FSuynQWsOdDwFRb8PQ812LtH2TdOCpNybpoWZmo6BeTP4vJH365h/Z0Oo3GlzqPTzk
         QiM+5BuQ2P7rlmRhhQ3OVu5wRadJLiZHNSYZNDXGYCojaeJhupMWJpyix50cWp2+CmgJ
         OFOugvrmAYr2xLuA14LUXY0QiBSZ4rdXBmMmJDkw9Z+23bCO7q4CUQayAs5IMNGmYMwq
         7ABooScqMT1KJPzbY0VRQZtezSQkYxcgqJhOGQiIwa64azoE6ILMgpLwsgcJV9gezujS
         CpfRXQXQoZeV2PEBSaxx/0ufaiTqDUn6ujkZ6jYckjM2wfVXlFUVYPkwckqZ8uaXuRhh
         UMAg==
X-Gm-Message-State: AB4q+uGU8Au7pBrOuPB9kgLN7ayV1kEVwBrB2Qa1Yfe3gEas7f8FE0oA
	Kb/Fie4NrcDGeV+8tajXVbEZMdZkSeVjVBp8XNYcbq+KV/YDB++FDBPr3Uq3mA==
X-Gm-Gg: AZFdTZeH64YF44FSz6jRA72rjaPe4R+Exxn8IumOiUsQMFRKGoSByCpEA/lNzc1nkN8
	SMIisJJZzhpD9IJR2VzNQC+L62ChY7St0nK7w1qgNVxsIYyV0LWXeY7AAHji3YAzj78ehI7tK2Y
	r+7BTYb5o4V3pqCRTPhMjWjFtS7qtaP1qhzRCrtHsnAcLnhjSIo3+h41vmpeDeEaIqYKCyx4LqF
	hiH1c1quvqJ3j+dekxq3RSoli1SvQr8SxdiH4f6pKzldEOccX2kIpGeYmsnxzaTSUT/Kr09V+78
	MBVg+nTLwxsftiJ6I0VZUmEWXtFjQaJ07/8BDr3n1ozPpMyetg72ZWYXAQj4AVZmOF+FrVIAqxf
	Edfi5VYyZa1atjutTf3b5YYYkXuFuKPqiwF0n2W/tv924Aq+d1LFr8jhR56X/uZqm4G+ls0dBcM
	KP2YMSjOOYuTGxk0cweGW1P01L19sFynBc3ubGn1uR7ZWmxyjF0seLGIWJPcIONkWASl2PxP1+Q
	+uAG2p6eHsv9csPpZohbiVxYxAu4Ie7tGZ0D0nSUPG1odPwhX+6XgXNLlpvTA==
X-Received: by 2002:a17:90b:5610:b0:3b0:9cc6:62ba with SMTP id 98e67ed59e1d1-3b8ba828d0amr842478a91.38.1796956127523;
        Thu, 10 Dec 2026 18:28:47 -0800 (PST)
Received: from [172.17.0.2] ([20.64.182.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm819025a91.6.2026.12.10.18.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:28:47 -0800 (PST)
Message-ID: <6b1b5fdf.b8af7934.40acc.7a22@mx.google.com>
Date: Thu, 10 Dec 2026 18:28:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8657273468194309746=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,RESEND,v3,1/2] shared/att: Confirm indications without a registered handler
In-Reply-To: <20261210113702.690719-1-simon.mikuda@streamunlimited.com>
References: <20261210113702.690719-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8657273468194309746==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238216/

---Test result---

Test Summary:
CheckPatch                    PASS      0.58 seconds
GitLint                       FAIL      0.39 seconds
BuildEll                      PASS      20.60 seconds
BluezMake                     PASS      311.61 seconds
MakeCheck                     PASS      14.83 seconds
MakeDistcheck                 PASS      149.39 seconds
CheckValgrind                 PASS      362.04 seconds
CheckSmatch                   PASS      323.61 seconds
bluezmakeextell               PASS      138.32 seconds
TestFunctional                PASS      1272.48 seconds
IncrementalBuild              PASS      345.31 seconds
ScanBuild                     PASS      1206.42 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,RESEND,v3,1/2] shared/att: Confirm indications without a registered handler

1: T1 Title exceeds max length (82>80): "[BlueZ,RESEND,v3,1/2] shared/att: Confirm indications without a registered handler"


https://github.com/bluez/bluez/pull/3022

---
Regards,
Linux Bluetooth


--===============8657273468194309746==--
