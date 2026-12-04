Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350481;
	b=dkS3qXyMY/AnTV/gGkXbF3BUU1OsnL96umWsV1ncddWvWVazekbd2k/hLvkwSbHl4xa1
	 Vt6/+UJy82V3OR+lTEJDVmE94K+bIEwK0JttF4a9IC2FOla6UrbtR0WC1w+B3maps9p+v
	 MpAJlvX3aEEASA0gf2xw0y86Bv++XpPc3TFGjhMWVSDd4APFy5hEjojpHIZnXBbRgs1Ik
	 VJXsZIayzdCuDyUHxzT/bZCdRAOG/vONpR5w7ZnL/t+YlRmzadDtKwdtyStNqepLfMBXc
	 e0HwtRjctlwV5tteJTgqvJyHIjrkwWNJDD0UOS5RgXk89W8eVWaoaNyQY/BJTqpHxjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=gl1K4e59So7++jxdAQgYnEh4nE0Btqt/XjyXIbkFJhw=;
	b=k3MAvErrA0df0/ylkguyk2iZlvtC7ZYgWmDxJmTSjRhda6HSKFBg5HpFtvMunEjhj5mo
	 33isHXUKoYV418Ys9nSXgIQdcaKGLjPhi459idePK8INK9BZ2G6Is2JDOjVOlV+0v1Map
	 icI4oVKy3nTb+YhoZ4Bo7NKnOZvxYureUPXXSiBt6SNSq21fbQgTgANBfV/RhEv5ECnYT
	 P5YXcXb3YjxSnMS7VK8eFZSa/T1QBP/9Tl8quHI+vF93FTNeoG1vk++DcfVsfNOjFaGX8
	 +2fUuVW02i1ggl86ZC3GJ/l5c+FAEtGVlRciHWYSyAf+sizSJeLxJgxpAMcEr5dMl6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXNyHbgZ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3233606A683
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3233606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AXNyHbgZ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so888285eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350473; x=1796955273; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gl1K4e59So7++jxdAQgYnEh4nE0Btqt/XjyXIbkFJhw=;
        b=AXNyHbgZ4jWlZ8cF+OH2LjbvfP42cGpgw4uaMbdgj7RestOrGb40jmzdbucCVIta8U
         K01CaETJoo4OiqeMx9cuvBr/GBHR20WCKDnGDJbxtJNIliJ55CEYxqTwZVlXCyBP8l+F
         qnKlMCp4ONrmd9CPLqOIm+9FPX8yZ71U9lxg1bScv+ZDplPGPfZWt7ehm8gRhYdZX4wH
         X+UEASWrWJ1Dlpguwe8nsgzk7dzYtpiN1Nxgd7WdPi2mEKEygxC+KNbH0HmsPOLLMwCd
         LrON4yEHJ05gEylkVt9qvmLw+6AmMd/+2s0dJesk6frZYSer7s3iu9ejdI0RFsrc9S/N
         6uTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350473; x=1796955273;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gl1K4e59So7++jxdAQgYnEh4nE0Btqt/XjyXIbkFJhw=;
        b=SSDjptLeFKuJJWX0+cMwlWRTN+QeN0qLgy1o+Z8az2kAyN3cLygIsMt8QKxrMKaadT
         +JZv4MNdVO8exD1F/6MAMOVPFv39+xdL4hMUdZ1ab3gfiV+ygig88+Y6MbumiZQJGZEU
         VSqtV/oDopLiq+XwTD7rm8zuvA841gMgZB7ZOKCF26XwctaV/axRMPnHOQJ5/yjO5GwF
         fhmQzysErwCHp2Q86hIpeT75n/sXOQiEGtnSYNgDiDTswJulz9yQd9BFQpE1NNpH7XC3
         JlwtYC6pNEPs68rbb8aC6p36KPnbTkk6ZbCGL4a0iNNyFuEii3rb8fEui5yXgUc1/uF8
         IpNQ==
X-Gm-Message-State: APuU4Z/Txq5IEwuL+4aOfBmcqsDnOAHHZHod8IXC67Yf2AUmzzcJG2Yo
	PNUeZxQPQJ8SAJ+j7D8hgAwy1/wKim/PNqGU1ZXOuTIPQICkddWxy2yzUHTyFwd/
X-Gm-Gg: AZFdTZeZWQdWAT3YclAO+rnNFcHwMxkWFtdpql7pDzDATv6cDcFQIANJgpdis4QxtON
	Ni7gRjxX+VVW4+1DC+xwbMhCTNH7NC7JH6kuPlAbjUgay9bIIwWzIYbxvKyQthRZ1O1szVLQTu4
	CXqqbdhf88R5E6ZKXz8muTBj0ALZHTerdVgOKwcjF02edtHrZOsbjsZ9vpQDkvlu/IauVZKwoKW
	/YFRv8fSGaTQm2W/3k1jy1LSUvsCPH7AS172EESOFyJQWnPf/Mm0yGRtGpYp5L+d5eWUwQFoGB/
	A+ipaIApdbz0fQkRVnundd9ox/YN/bElXrkS5SNxK5G3+NEmAidUYv+fBLwJmO8Ab05yacaZ4+x
	a33BkAD/26FEAT71CbdPiywRoc3nZx8OCUpjTdB0bHMeRetMPECEgU2huPOnStfwqCOwdnKJRtJ
	XTEmSwVCQJE8tMmJx8h3fdtJvMBN5WP7YzamwbjqtyXJLfEu7TO/pFfZ0EhnXeVvADAmh26iono
	07s/6vIP5rRZ7s3W9JFZdKNK89JA+QW2Vx/U6WXuGjVoROkPD5Yz5FSTjnceD8P
X-Received: by 2002:a05:7301:1:b0:386:a554:1074 with SMTP id 5a478bee46e88-387521cecc3mr578008eec.25.1796350472971;
        Thu, 03 Dec 2026 18:14:32 -0800 (PST)
Received: from [172.17.0.2] ([13.86.196.207])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm1884499eec.8.2026.12.03.18.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:14:32 -0800 (PST)
Message-ID: <6b122208.e5646aef.290307.be49@mx.google.com>
Date: Thu, 03 Dec 2026 18:14:32 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4735411985367446549=="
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
To: linux-bluetooth@vger.kernel.org, sashal@kernel.org
Subject: RE: Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
In-Reply-To: <20261203105952.3324247-1-sashal@kernel.org>
References: <20261203105952.3324247-1-sashal@kernel.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4735411985367446549==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230482/

---Test result---

Test Summary:
CheckPatch                    PASS      0.63 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.23 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      33.51 seconds
CheckAllWarning               PASS      36.78 seconds
CheckSparse                   PASS      38.03 seconds
BuildKernel32                 PASS      31.18 seconds
CheckKernelLLVM               PASS      32.65 seconds
TestRunnerSetup               PASS      745.57 seconds
IncrementalBuild              PASS      29.08 seconds



https://github.com/bluez/bluetooth-next/pull/1280

---
Regards,
Linux Bluetooth


--===============4735411985367446549==--
