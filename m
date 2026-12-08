Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765400;
	b=ySPXdo0sj9O/dM9sxcCV7PjM3CrsZiHepD5vDnhCXEMxkYrZuIXkvA1utH9lA/L1wjSN
	 8/TqyHtSjIVQsagoCL6hLxTeRGSEvgH1dtXvsLifdtiyaHRMmHkycbrNsE021H/abKyVM
	 VhIEG9gluUkMGfHjuHMRSN3Aea1Ijnj3Ov2Qpd+IU7AqvzT9hV2grFT8T3kRHI7BOI8Eq
	 RfmnZQmvJDNDP/z+TvqD0EWCRDgd7XKZlRTw2RKhSUCc6O9/XH4vk6AGIJnmI25RvS00X
	 bpIOMQT7FDBOSEB38L9W618xVLt31dsCcLLvyYmEvxKCMcbrYLrRr6bTt1H2magjqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LGrL0CISmZ0HPCAUidebrZyUGcwLgeT8S5Okw31muLA=;
	b=mIRN99NLBKaCq/8EN+UMoJFnTt1F2/3RG+4zXLbLC/ExTwH4gs+YMftP0Xug4z8mIq/V
	 yeNsrPHBTyb/52XJDAoC/MNg+bas0TrAzvOPmncQqbWYIbwgDYW6xB+PO1B0QeOJzchj3
	 nZPmMcov80LvMXvThymBIMlfc+9PZ3GElzGHZmOUVhf6oI2KaGTduROfl53ZK80GRB1Ag
	 EtYku1LvuqOJoaqc0DCRBt4w7965wGDwsn7zi1u/c1+aCop63eHSywUNpHtJl9Pk5622j
	 Vu32F0AoZcH97jqvzS/W5wqDl1IgrGsPYBaB9o8LwuxwYk+FIN4IY6cL4CSS2+ORYBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw6dCYmA;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8727C606A680
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8727C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vw6dCYmA
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-702fd86d674so212905eaf.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765399; x=1797370199; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LGrL0CISmZ0HPCAUidebrZyUGcwLgeT8S5Okw31muLA=;
        b=Vw6dCYmA9qrT5Tmm9eqnXd1j6hz8igRsgXz0rAJLAhW9pYE2bUITcNRqcKya+rmyTs
         xeNZtFgy6CsPytkkFXgESwTSCvrhqKc9jbS0Scb8c3FS75v8QC7MVtjEANVFV4DZzKQU
         m19pg194+Xtqapth1YOjbWOeHItTig6khFcFR9Dj1qYP6dcJeii4m64bMLHjatMEl7Mt
         WUgy57IN/kPxSj1WsfLGWZEjvmtF9gqO4DNUEm5u/zRAirA4LF6vnI1FeSwufJ8B0Tbc
         YByrWP8vx6FcnKJBRwT0qKWL9W55v4jRtZAWCm1flNdDRRlpjUQaQwxdmu3ShvVd/epv
         8Bjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765399; x=1797370199;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LGrL0CISmZ0HPCAUidebrZyUGcwLgeT8S5Okw31muLA=;
        b=d7B0/1SBo5fs8p6kUVur3p227IyRJVbFFFSj5nao4ESxYTgnhomecmbxTEH5HzMaJ2
         OzgTjJ5+louPt381UZ1W6nov22BNrKSjo25edsCsb8BjbfoNmtJP44XdpuOikwnILe6N
         GFtvLewISzbagltHtupujRNCZ246NE3Te5l9Utyu2/JUbIEbgT7beELKc81ftdn2b5e1
         2t4uqf/6uZosanXuy9P8d+E547+kktFJxKBtpq4t7ZckYSOQOzNMpPrhc7JATkn7sJjE
         3m7orTKihQnMPy2/qXzFJSSd0PWWfWACSyZyHiCa930xAn0ALbKwA1tICDQIGOHOlAV+
         0xrQ==
X-Gm-Message-State: APuU4Z8fCpZVIoUd7oFiZNGaZG31+63wp6hE09MecEBBiGG+VqjExDkX
	l3M8NZDSUmfA/g4K3Hf/aj9FT9pGkA63IgPofXPW33smtLQjp0ZlC+VQcOmuEQ==
X-Gm-Gg: AZFdTZdZ5QKD73gpLAj6Sh+lhCPBrsZFaO8cSRHaLMVnMnbY4zhGPGQIVcPZnzNj4k+
	oUuJIkudnQBJP1I5afUuWFom/H1U9QKvGkMhuvcw1NHsTwggKzk4uPgpTzyJDdjlyN6k4jObHxG
	yr06ziooWVvHpaBPJQaMtgzbGXaFd3KHvHt5z+hrzGkuFT2ijPDY5p/bv6okCtgF3SrJwGahtOB
	x6XSn4ojIOJPAhEngOAtsOArbehFvcoCCe9o6zrY7n60eFeM0XxV+EFq2N1M+5DuAfawdheQEHC
	+H87bDhiQefpSFqiBpHBMs199ASpbXwk362nVUHJX84RmDlItFXS1CPc3UR0yvauh+NJyQvjGmi
	mGdxfzAS5kmT5gIUn2djXRMzLrZz6fB9gMhOmVArXbkMLlje3+3Gn+zwtqHXiWTTZhLJgbN9tFf
	9/dEVvwvVwtU4MjBsS7VpVlCD18yBsvvn3Fg4jpcKbyD69Hz0eGaw6O7OAzI10zt/yvVSWVZdV0
	9iCun2Lx9gmCfdKL/mHnoloX+gfviPcNRUdD7fJcLUi2rSZtBmazYrtxWRhZRBg
X-Received: by 2002:a05:6820:161e:b0:71b:7b70:671f with SMTP id 006d021491bc7-71c29c555b7mr701549eaf.71.1796765399380;
        Tue, 08 Dec 2026 13:29:59 -0800 (PST)
Received: from [172.17.0.2] ([130.131.206.38])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm580297fac.8.2026.12.08.13.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:29:58 -0800 (PST)
Message-ID: <6b1876d6.b0b6965d.5a185.f56c@mx.google.com>
Date: Tue, 08 Dec 2026 13:29:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5912808802647989152=="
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
To: linux-bluetooth@vger.kernel.org, weihong.guan@gmail.com
Subject: RE: [BlueZ,v2,1/2] adapter: Record the flags a Set Device Flags request sent
In-Reply-To: <20261208162603.1275131-2-weihong.guan@gmail.com>
References: <20261208162603.1275131-2-weihong.guan@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5912808802647989152==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236025/

---Test result---

Test Summary:
CheckPatch                    PASS      0.40 seconds
GitLint                       PASS      0.26 seconds
BuildEll                      PASS      16.11 seconds
BluezMake                     PASS      233.90 seconds
CheckSmatch                   PASS      240.41 seconds
bluezmakeextell               PASS      76.54 seconds
TestFunctional                PASS      1032.55 seconds
IncrementalBuild              PASS      234.81 seconds
ScanBuild                     PASS      857.56 seconds



https://github.com/bluez/bluez/pull/3004

---
Regards,
Linux Bluetooth


--===============5912808802647989152==--
