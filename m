Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621085;
	b=VIHDr/2g2chhtocLa5C4A238o51tCQEp650JNNcTpQbSIUxj0anKpbYYZwRf0mCCk/l6
	 j5QLhX7i4cqUOiQMVCEl++GSPBLSIV/u6gWWTHEjlmzjFl8IpDhazOmxEv2AVXFUDtO4K
	 4CtHgZM6M7kbY7FxUlUVQSvhMW2Y5io8GPEzJVoBtXoy8uAY8SLUDkXl1DcE5WrpyDaxe
	 MGK4EBWVcyEO5aY9C1zUNHvt9+13DOeGrKMPzbIpMFRGJUuZ2XGLDTyn5ZHTlhDWTUmiq
	 kUkfKIoNQ5h7ORBhzusH/0fWi419bcfPfqKQHhsblzx1ZrE0v0LeLK5lQb8m2AdamyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=VRzqwyBP0mHVFjoO16OLHdmYqxU47xayw5w36hLo7oQ=;
	b=4bO8wk51PJ4xBlGu0rChWanESKiX3jc4vFu/47o1tvgrZdf+Llsx2kTJN7JpnZ+TBZp6
	 6S4OrTK6kroa0590ynWhQ+qzOAWcls9t4UxfHX2wN1eYXC8vwKo1CYkQw2yPNHzalxWmO
	 0bT8lDd3jti2gHtUL9lALhaFFlfozK1X4CLyE/dXEx5U8AS9WzAst7KYu1nw91+f+hpQX
	 BPr10YSbUoqHr3xHk0vjuFxKZYdjyvN87REwb7lNr5wCCG4wFG8KYcAhChm0Eh/o6/SpO
	 yjdS++lf5joA43lGMU6dUAoI6Js1B5KFXa1pVPdEugPkkWTm5ZRgZaLkbEtmJt4PCZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M23ca8vT;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8A8606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F8A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M23ca8vT
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94958650b09so211189685a.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621083; x=1798225883; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VRzqwyBP0mHVFjoO16OLHdmYqxU47xayw5w36hLo7oQ=;
        b=M23ca8vTFbtalVzjfmwjVsKLvoutMfP10OuY3FLL87YwjkadGl5ZUsvbHK1qI4aUlm
         Lu7p0K0xCDdCh4DttsdQh0ge4PUgFWde2hWhn5kw9bTFX+ohMYp5bzhC8JZn7ugUV9x6
         Xb8LHiPao2MEoKV4NQOryIIW1yVdjuLd1iPFHmorvJyZgy39Xqc43smSy0DhR4O/eYX5
         n78HfHT9ORfzoA27k6/Y9gntwlpd7fWo3+mFXo6OsyisEwSiCz4erNyMyvkZMU574SBH
         jsRz9Ye/KjwIeYnXpV5LjDGn2S3+9UhYL7gdk+DhqyPdg/huyPCMYyGUaFBVTKrr9i6y
         B27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621083; x=1798225883;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VRzqwyBP0mHVFjoO16OLHdmYqxU47xayw5w36hLo7oQ=;
        b=jWk7+viWYwuQzQ4jl4YV9E3JfScxuc/4sBnSzrhftfy9vH8i7RaUdRqYcdsbwTL/B6
         eHlyNBNBKnHznaNCiCqKLYes1OGMnkWJmwt2+tADfgYgHpE82cfViL17Vc9x3ohtSVSe
         0e/hRFlL8aRzzpNfiyaM+lk9LVfbHR68hnFScluy6CYaS9HjWwS/UHYy6Z7i3ia4CDIT
         MMNZRZ7uotopGGM/wfW3BNBWMf6FnYUiBJGTuNtCxGOzg0DJHqAzQknuLazSyBRu1Brp
         XkKxK/ZQYIUE1IMszfT/s6PhZsW1OFR8sUthtlyah+EyQrX7zS2OlsU+7KK9GCxYRcgS
         t0cg==
X-Gm-Message-State: AB4q+uFSV0FNUkY2//gsNqYjqhrmZ4p/xTK01V9bJD2M1tIteHwofQTE
	COfIcKsfRxlsEfX3NTv1Rkn+X4STIxt3+RIEbosWK1/7+HtRwTteyoagvsiMvg==
X-Gm-Gg: AZFdTZdbhrrUVgpN0QA/iRyFeBSwNkg1I33NiseCGmDileVfSc873qH6l+OFkJBZmF1
	nn0L/XGMTpY/v4tGd8YLFvFi46WqejpixkeMFGld9AW7AxI1D45N7GRcCe8hS8n7wBqu8bzQssU
	pj+vN5SnVuoUT9dc1QHybWtQelPywHedJB742Y8kgSg76Nj85HJgQ2XRxziQkiDuh8mretaKrSO
	jR8QvvZ2J1e7C8aDidr+IbHbo5M5in+7Pdkc+xkl3kGNBFiMOJ3wfQN/vzWraR/NaZvzk2FJC4V
	BgtwScC5P6v2P/p4YUqJSAtqL6tA+SI5rKztSF2NmhSyPut4Xb5X7p9Bwwtl1L5HJhgTQOy8bg0
	f2CQZzK5HWtDuQnCHs12AQh85cP/YaGjttN5/lgsLTP4ARMG/xlYX2NtM4p7akaozjBGbX1SQoV
	cWwrSypVeBb6z3xRfIJH5c4O6PTNkrvXdKX/i6+wUSbCd57P3J0FbizL/I3qFk+IBRzDBbMe8Qf
	fbNsx0zc70QfozoDaml5QmJT9rQnZzluaqZckHa531F/zPvpNqG3Yam1DhlasXvzqi8cKul/iVS
	YE0GaDFeHtIwbFbPSYhULaPTdKqhTAkF1g4dlebF+CvqBd9XVw==
X-Received: by 2002:a05:620a:2a12:b0:949:7502:697 with SMTP id af79cd13be357-9504eb6129bmr616315685a.63.1797621083435;
        Fri, 18 Dec 2026 11:11:23 -0800 (PST)
Received: from [172.17.0.2] (ec2-52-7-11-124.compute-1.amazonaws.com. [52.7.11.124])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa8016fsm715941785a.5.2026.12.18.11.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:11:23 -0800 (PST)
Message-ID: <6b25855b.f0b011bb.46ebc.b6e2@mx.google.com>
Date: Fri, 18 Dec 2026 11:11:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4233221144950062232=="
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
To: linux-bluetooth@vger.kernel.org, pqzmggg@gmail.com
Subject: RE: [BlueZ] device: Don't remove storage of merged duplicate
In-Reply-To: <20261218090859.369567-1-pqzmggg@gmail.com>
References: <20261218090859.369567-1-pqzmggg@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4233221144950062232==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247757/

---Test result---

Test Summary:
CheckPatch                    PASS      0.45 seconds
GitLint                       PASS      0.32 seconds
BuildEll                      PASS      13.33 seconds
BluezMake                     PASS      206.24 seconds
CheckSmatch                   PASS      187.26 seconds
bluezmakeextell               PASS      66.83 seconds
TestFunctional                PASS      1431.61 seconds
IncrementalBuild              PASS      208.35 seconds
ScanBuild                     PASS      707.61 seconds



https://github.com/bluez/bluez/pull/3072

---
Regards,
Linux Bluetooth


--===============4233221144950062232==--
