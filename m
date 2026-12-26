Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319693;
	b=vA9Jn5VQ22i9s6ePotI9ksbyJOsh5liIx6tkGpU0TIZuz/3DBQP7lf1UPlYCExjZccH4
	 4iLPtZyBZCn8XXze8y4pbxx0z5pRp7Ed1rAThrxIip5gJwrkJgWqjSPhIPY8OUj5Zj+iV
	 zydQYjht81vr3rsUKKt+28yBnFmV4zqNwsuCQttFzJdTzMi86NMmi5/AFg9TvprlZrYiV
	 KD5TGCQBmZpDa32Z1hzSSyXUJiEGO7OlNxSpV/MH2jNtSOnFVDpozpKRf7IRqcDjeU9JQ
	 QVe+BPhc9c0VeZUIfIaVErYS4c2tOHmSeTXSjH5Kp0vWy5eLz3eHUKVw6eCMo1mZ4+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=236ss7A+CegRI0qPO5li53pFbolzU4RQTGhiQR2ZbIo=;
	b=z1xTJbgBsNbTSKvqmNNYDkXCKHnypbuWhxMZO0iLP664vq1P87kRs2aazbXgZDJ0npgC
	 GGZVq+4WcNNVsMfhj3kXqPOJNaOjQhsDNaA9CAO9XAPGEoxKmE5fhwozFzvuKWMe6XulL
	 Xwa0nyAE3m9D9ouPp8AxSLAzKluQjlNVRHQGuIO/AxevXw4NTGr7NO7JcgP1dhsd3SPJZ
	 g8R9u9nu6Y1B+PXo/oW/NE8qri9CuTHaCTZyZb/NIoTYjs7qxxUQe7zmbeJ25hoeiUwd8
	 FV3ci6TIJ3e7040Gc66i0jZe2b9P+WyGw3znQyZRUFJp+Lclbh30X8Ghty+GzMWBBKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dymayvyb;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02B8606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dymayvyb
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so3591526a12.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319692; x=1798924492; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=236ss7A+CegRI0qPO5li53pFbolzU4RQTGhiQR2ZbIo=;
        b=dymayvybC0yku7mJrD89V6FfCVDWgjO+54mEubtcNBX2yjj4a5DewFs0EGbS7mqSLV
         0iANhdwdDC1Ajbxk6q+6nk8nPup96CZkj/h/PIMQyAdvdx47Ys6WazF7iZhnOGIZ3N4k
         JmKUD876p80GbznXlwZgLh2hZ2fgzw1K/p9M6Gw5OcjoZqN4/SFUg3Fd8RJHZA0Xi0E3
         Zt3XMII5ZfTsd6Hf7dBIX7op1t2pUshYV8uBFSXgm7YXw8BNbD6CY+OgiXfIoiL1cD8D
         I8ra/djbL/Km9gYKyZpdGkTyGHlbDzomU/euYzhPAAiAA9TwJbfsSkFtHRxM26QyyUv0
         cB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319692; x=1798924492;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=236ss7A+CegRI0qPO5li53pFbolzU4RQTGhiQR2ZbIo=;
        b=fB3S8aY/bn3U3Yl1VK/oYa2PQ/p7LXOSZtjZXsIrVeS/vrS1FWNTH+riXIL92I786E
         jE5Na7xzmFZyzNN7znRunjc0jfn9FT57YWjMNuviPsct21RmTA1HeCd6NQVW1DEQ1B5v
         OW5CraE8nG8Ua8S7r8B3LpcKYXp60aOqLgFSaC7dWOZ2ozeEfh4rML+pmtAE7zCHkJDn
         ZvzTV5LqCo6HgRR0qH9GufwLcHY8Wte9vxnlYWjXqasMFh5ZwSYGsmvnMzP2rrtMv8/y
         zildPlprUACUIRfpEBs2wmuOVqzausOpShGY5f/AZupvqmj/BRXSgBMVJSH2+1SeffBX
         CgZQ==
X-Gm-Message-State: AB4q+uEB14jvCOjACuK9XYsGwZSGfRe3ihcHY3puGCge1n/Swiu31jDm
	kV2gcoH637gCkMoQPshO+4y9Uj4z5mXY6EdWA37WL5oAynM4CMX71d8V0tOUpQ==
X-Gm-Gg: AZFdTZdGhxuzBOvA58iyIkHMThEIja8xaU5nYqZKA2jtjd6h24Zq/F6F8r3A1gO9PFu
	LMu2IGE8Dtqxl1kNdrK4hKZAmghcv2HkzPNAPNsm9hai2INMw9wgokxv9qQHZIDr20bRRynrkam
	xFd6NJnc3lkOQ0FdI82UEbH3VEdGp7ScMe0swggiWkY+9jCYJkLOxF63Uxoia8rjgqVKxnH3VBo
	QQWrVXZcD1S7SjXCFIzKchWOL+ij5VxIXLZyRHCUOK++GgKXnRgK/lUmKw4cQqMSv156E6KZEAO
	rfZVkyQDJ9nNHAlWCjl1kEkNOepsGVFf5mNIz+S1EkaXWbBhN7/TGndhiw3uBHqL50fYFsGqpAZ
	WVy11RGLWTJLh870Nnd52oX2fVAL5hw271SeBoOyHwLf5IxpmiIXsURIUuU/nBtrYuM1QFA1jRc
	JHU061C16saSQi1p76xFLYLyG3xT34i3A5XqLNo81+dx7bMZHC2DI9kWCQo0AZATSOnRWpMcGx8
	cnHyhRhCjWMlIqIkk2yCDwzKMOSeuF3ZsPiEp66jRpL5lb47dAVEIgEpb8/Ad/ddJz8UUGqk7zw
	R3o7tNxPwWX46iXjxSCJpu+R4IO7NpeFuekMfcm1AbyRxIsKdO9kkrmK8VIfA0j/
X-Received: by 2002:a17:90b:58e3:b0:3bc:283f:f619 with SMTP id 98e67ed59e1d1-3bc283ff795mr5480985a91.19.1798319691655;
        Sat, 26 Dec 2026 13:14:51 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-134.us-west-2.compute.amazonaws.com. [3.42.157.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm33171959a91.14.2026.12.26.13.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:14:51 -0800 (PST)
Message-ID: <6b302e4b.ad18847c.1d964c.2bd6@mx.google.com>
Date: Sat, 26 Dec 2026 13:14:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5777030552164912289=="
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
To: linux-bluetooth@vger.kernel.org, 0x200kb@gmail.com
Subject: RE: Bluetooth: btqcomsmd: Allocate hci_dev before opening RPMsg channels
In-Reply-To: <20261227-lumia-08-btqcomsmd-probe-v1-1-4ed92b9cefad@gmail.com>
References: <20261227-lumia-08-btqcomsmd-probe-v1-1-4ed92b9cefad@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5777030552164912289==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254385/

---Test result---

Test Summary:
CheckPatch                    PASS      0.42 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       FAIL      0.17 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      20.55 seconds
CheckAllWarning               PASS      24.16 seconds
CheckSparse                   PASS      25.02 seconds
BuildKernel32                 PASS      20.82 seconds
CheckKernelLLVM               PASS      21.21 seconds
TestRunnerSetup               PASS      486.74 seconds
IncrementalBuild              PASS      18.85 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btqcomsmd: Allocate hci_dev before opening RPMsg channels

39: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1453

---
Regards,
Linux Bluetooth


--===============5777030552164912289==--
