Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287003;
	b=u+eNCvttFc3fIF26tAIuZagjf0mT4PFm/WV1Z+j7QLnZcU3r8vPqjrHiVrWXhoAZ186R
	 y4Tt/ucF0ByqxKFbmV3OO83GXBVhLTnF1aCt6qsRM9LdsOenMGhIoh7qZzOJuIiRdT77c
	 uSuUnt35bC6EgKrsaJQfx11o7Nxk1TjqUGvysNysNQRw1DzY9cG0feIZf5ulUQiqTiLLm
	 MKDeGgze2goKcjMfMW7jlHLaS0LNmCqktDPBCVr/9wYfhIk3gw76ryl8cKEdlcf8ZwmOx
	 joZOodbhk5aCacRYBEeX+hpshWvyd6dPBzJoU7VSuHvMH42wV+iFYKQSS4B5/tXGZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=UoM5wfZw+uw5Ti5MBbI6XVw800N6huO4bHFCwaxRhrg=;
	b=QTHI86OhYOcMXaZ9jsxFwswjQ6xXAxsgNVYQH16hMDXjijt5X4WTkyzAJ9MY4rSD9Tu0
	 VSXSH0XeRvpPxNbi5mIFwmx8MiGgtANLKkcgCFBqnXWbz6QEoLzgC4Boq2O95zrZZULmt
	 uSfJGaK+2X84+E0TJj5EDh1VP2K/836/A3kQY5fWWdVC8b3EDbVNXYDdBibXvBdKAzcqQ
	 6MXXo47fJxNaLAu5WTE99CJ1m8x9NDEjfXoWUudrmc7i6QK1zEVfIulJVSE7oQfPAlMmz
	 aZHxm8CMo5/r1xefIMuD57jj3V6F8+Fb+1kYlNtELnvSDrOORGOK7eBdisiw0EHqftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPAMiiJN;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD61B606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 22:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD61B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPAMiiJN
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-930c0f9c1b1so14294885a.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 14:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287002; x=1797891802; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UoM5wfZw+uw5Ti5MBbI6XVw800N6huO4bHFCwaxRhrg=;
        b=jPAMiiJNRMeGWBykMJHWxuTqZd2DJludaBKtdH6l9/S6v4GpxIZWXOi60P2pKyI1Oo
         QMlLlJHZWWu9CaQf/J4ZFYzE7AjqELy7pFosg2cxvlfdwGkdj4uKb+VeDWiCwEhg/jb9
         3BLQakdOX73xBz3IAVr4zcWTrSiiU7YcawaNLiWEs13YWjXiEIwb8Ps+P7DtXnqKdwbV
         GUnb0NCrqbbPFwyy2o4aGeKv+e1LvV/l4HdNfgaX4XcieKRQNptVqcTNIejK+0X44pXm
         WI77Ehx/ThcPNrqrnaSKZcFW5XiKv9GUaQI5Ghmsim72mXEwtniuqtcjesux2U6ztVnS
         GgQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287002; x=1797891802;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UoM5wfZw+uw5Ti5MBbI6XVw800N6huO4bHFCwaxRhrg=;
        b=nk1eHqUVu4Wfz/vM1jc1zh6eLf6sJBp5uCY9P+iquwwWMPusIJ8QGw9NN6sH9TP3+f
         yucjlM/uJZeQPQTRoJS5bYEUS0P4pSwWlmOeAAm3ikVLW8qCIxVIEooWR/0mKggc3aHP
         qraRxi38Vr/QuvWUEMycDtDEc6p9Fp5pLsXxY5Oq9gE7icHC8eqe/aR6iKNKT9H3wuzA
         JWxfo8EJG2rZi1V3bIpnetLqrNnk96ig64+O6zCy5Ad1ZhCxyIn0danhxOXG3ZJMG0U6
         YdCKBGAtaq45HKz805gG5IcqkvUYeesOtgVnklDJ1YBjNcY/vCi39HbVZg+7bWQ1vP2u
         RAIg==
X-Gm-Message-State: APuU4Z/BJgG0MET7S53Pt+zTMzimuodbgLNOxKW3UVDkGCV8DYcrEnjM
	CfbBEs70q2WQVuIkzpkNMzTlx/VF6bnrddLLARJRemYcHp7EFOX5kuYGS3A1aA==
X-Gm-Gg: AZFdTZdwjsb04QojDPk5qph+iuOtl9RF8djKaCQQ7xWfb+OBw6q/AOJ6CkhlR+hv0yf
	rdnTnTmMXZhUq+ou383Q/o4H+W+Q44NxAtLHCWowsOp3wtwhaijDvd4DdU94UtwnkskGZJFSjGc
	IdNs8djKrYcwSwDPxYigOQkJSwi9Lu3L+2AWuAXK4pPovX1JGRgrHHJBtOKE8yb1MdNX8bFjEc9
	MWo9YnQI/QQmixjVoUW2txYdNRBQAPMyPHPNi3lRgn75FhS0awKuS8YAf0ghORnI68l8FLh2Wnx
	bmWd4epwhxA3q/oP1Tm+aThi9K6t+8V7RRrLg1UkGND0ekYtbykaHVHAcQolo75f3W+BVz/m0iK
	7/o4AFMPP+KeRgqIoXNZCTasCuoUCZuZb7Kf+o3zuRCgiHiRDhktKBVkzEAZASmjFJWu82GAE19
	zBqBwVCL0x2JR+FFg994/bIedLU75UP1dm3HZ4iV1yRWzP3821OqZmNi96XLQilf+oAau04EMQ6
	jb/X281Lt+Cufof37tTOlLvlQ2H7nN/tU8jUCnaZCTIsvgRzCMmztWMPrGhNvHVE4OnMjdwWK/D
	4LgLNCXma90csfevZSEuVJn6pl9duerm7JW/
X-Received: by 2002:a05:620a:2992:b0:947:b201:fabb with SMTP id af79cd13be357-94caeaa9ebemr37896185a.58.1797287001580;
        Mon, 14 Dec 2026 14:23:21 -0800 (PST)
Received: from [172.17.0.2] (ec2-54-211-170-155.compute-1.amazonaws.com. [54.211.170.155])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad7b3ae0sm26588785a.41.2026.12.14.14.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:23:21 -0800 (PST)
Message-ID: <6b206c59.202d391b.e6df0.765e@mx.google.com>
Date: Mon, 14 Dec 2026 14:23:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0785097869403045141=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: tools/test-runner: Add optional log path to -d and fix --emulator
In-Reply-To: <20261214-tr_vs-v3-1-cd5a22a86546@oss.qualcomm.com>
References: <20261214-tr_vs-v3-1-cd5a22a86546@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0785097869403045141==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1242876/

---Test result---

Test Summary:
CheckPatch                    PASS      0.89 seconds
GitLint                       PASS      0.57 seconds
BuildEll                      PASS      13.74 seconds
BluezMake                     PASS      208.14 seconds
MakeCheck                     PASS      12.74 seconds
MakeDistcheck                 PASS      105.09 seconds
CheckValgrind                 PASS      254.46 seconds
CheckSmatch                   PASS      184.97 seconds
bluezmakeextell               PASS      65.90 seconds
TestFunctional                FAIL      1028.01 seconds
IncrementalBuild              PASS      209.52 seconds
ScanBuild                     PASS      716.44 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts14-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3045

---
Regards,
Linux Bluetooth


--===============0785097869403045141==--
