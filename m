Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892163;
	b=YXsYpz78fctaaN1ZLsXfXdDTfRrbVmVKSFnDjfAC016Zbu9QRgjFAdrtuE3xeYd2S6gX
	 c3kVHmo5BPNkOL2ilKXQH80E+k88SR75kp5pLnO8vcwgGyduk5yXGA2qzJEdkDx7k2qcL
	 BYgFIcHjcO7cMha77NMI8o8DnANxwbfLY04G28YLWrz9edlQwJ4V7BA3s5JMJdGqkbBwd
	 1pfZrJstIq1VYvWAViodxLavjOra15bV28NcuRm/V/oJq2MoQSCNvOcE6Mid8josYsXs2
	 9/wjDFz78QcdljfxamjAqVj4U44Jtu7rBcswjDPWENEsXPVE1a/4NwxdkpA0scpQw3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=X1TUtDc1GSFmbkicHx8uQ/WuIk6uDtqDia89J3nwPAk=;
	b=S6YQBSNq8JsDsOW6GVXGlcCCMF8kqb2iMjJ9JxchSYUaNSpsl8JA+Rhh2L73MS1FgPer
	 XGxycjkezTSccxyWwNzarsnS0VdmpuPZc/A277vkYv9Jxq1gYg5u0V//aYgHNA1Egf3cs
	 JNWlJ2gEMIBatVcIIQw4scEYHZF1sr/T8b7CLfxDi8sGe2YdMr7m+qNxshataeMp3pnjb
	 uI0mukuiTezPrnEhQElF5OCLHrmBBL+4NRiCPOqt2X77LU1HNHmS0t4M4wuoWVA5Us4/a
	 0dAZAyn/qkSvdR1A+BqwtlUd5vydYWldYJP/bi9MIu8x1gZyLz/QJ8srno3vNeF2twg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plpcPblZ;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B047606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B047606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plpcPblZ
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949589c1495so34995585a.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 00:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892162; x=1797496962; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X1TUtDc1GSFmbkicHx8uQ/WuIk6uDtqDia89J3nwPAk=;
        b=plpcPblZSt7gSVpqowyzUJrEIQUNYIdt2jOirsRWwsF4L19uIKfainXziwDqpGvOmS
         qq4qdy+cJuVIUvtap8STYfdt+C/339imKMKqF0X7uk8ZmSoNsWWHF/h8al+By2DeE/xu
         SqMHZZFK1XyyRZtqqvZqqS3HxvCEJOdR8vYa+DSGGkZ6miWqItlv25SyzetL1DWcX9rR
         oxIQLAy50QuoI/mqOL9hXBHPuDdYtZ7fjcQvSRkR2kC951LVxlRK68ktcsgcR1YWgwKT
         oJ84YVKDr/wmegRhbQH02lna04i9SottYCU1xB1UBuZR8jTTooeHPa6ZCmu8Jmgs3i36
         pRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892162; x=1797496962;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X1TUtDc1GSFmbkicHx8uQ/WuIk6uDtqDia89J3nwPAk=;
        b=LrPidpSZxri+NMYzLPUv010x586Wv8HrtW1+4agKqgYJAiwB0f4p1wDq4BD8ebG7TK
         cD5ks8NkDm4ZsZ5obIPSu1DCvCK6mbcvwfJ/hdIqobfdQ/TeT8iK1xWITFudzfPNDWPM
         BZg/DTTs4sgZaEJSdEPTizAYsz4FBoOsFs5V4LLdAorgp3mUWfSo0WdMbju14pjvl7pc
         QswZIS1+CtL+CgBzsURr3n09tF/UD2NmwJsiV+V1kUG7YPv6jTZ8jLhjX78g7M1hdg3e
         PV2hlb5k4dbrpKv1OUwac83kfdR5oXJ3WsUbBCX1BS5kbnJyXRBA4J1q1vb3iXPSn4+n
         ipQQ==
X-Gm-Message-State: APuU4Z83fJAXDf4cU019kY8myHhcKB55DM85Mqyf1vlY0AvvqBgVOb4F
	kizNeXHD056H3GAZS05yDEGWRFiAwz9KsRiporAFpa0/4/RrpjlT24aEscsyWw==
X-Gm-Gg: AZFdTZfaOoMlTXWktFvwm0yZwPsxsokiuLXv3FWwSuDz2+GEmvRTjlZrPLEqfzGM6AN
	p7VrBT924dlDU6RH8Zu6Nkaemr/xTj1AgJLzBmiza5GVW5EKDYOgsHlV7p8iV0tOQX6LnN82qMA
	9JIh9A3gn85kCIm+ysPj933bdGw9fZj/g7T8Dep2Pf7AzXgMRnfNg+GHWfMyBQl/r/lKQFivHzN
	+nyOTRsTsydlqdmpUXcmAcj/PQF2wl2gKd2HEeZ7uvBIGrmTaUc4pZOS/7eVvjAGZlvjCwwx9IR
	dDMRg5qLPNo1aGXMXIkSU32cP2v1ytLyUg3fqxDcIV/vj44sQzhqLFz2uFl81nLDjUCt6g3YCka
	mIRXt60nMkXxYLEhcKNdnUmp6R7aMOlFUnh2tvAezoUK573PUqVwSuLlGCkssI1tqsGCCeBkYjA
	UXMAfdfbZMMw7CQgEbvQJQfRIndvhBtblgQMUjaB3GkgGB1T9TrKap77d3/pdt8KZpvP2WMtlAG
	RkrSep4ulJ/4m7WzH6uEqW8UdQ2rAR/zBv9vDWCTtofuyO3VDX9aPHuRzGeoAVrwhZIwp4+pRt4
	S2yUyhX9KvYBzRnok31srBqgB4NnshqDaHqdv8YGpfzKrDj6JG78NsyBYg==
X-Received: by 2002:a05:620a:6f09:b0:94a:82fb:2cfd with SMTP id af79cd13be357-94ac2efa274mr939613785a.71.1796892162046;
        Thu, 10 Dec 2026 00:42:42 -0800 (PST)
Received: from [172.17.0.2] (ec2-54-211-170-155.compute-1.amazonaws.com. [54.211.170.155])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923d4b24d3esm10219746d6.17.2026.12.10.00.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:42:41 -0800 (PST)
Message-ID: <6b1a6601.e14cb2d4.3423bd.259b@mx.google.com>
Date: Thu, 10 Dec 2026 00:42:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6003030622134932939=="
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
To: linux-bluetooth@vger.kernel.org, akolesnik@astralinux.ru
Subject: RE: [BlueZ,RESEND,v2] gobex: Fix utf16 leak in g_obex_header_encode
In-Reply-To: <20261209204316.206497-1-akolesnik@astralinux.ru>
References: <20261209204316.206497-1-akolesnik@astralinux.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6003030622134932939==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237507/

---Test result---

Test Summary:
CheckPatch                    PASS      0.37 seconds
GitLint                       PASS      0.26 seconds
BuildEll                      PASS      13.70 seconds
BluezMake                     PASS      209.24 seconds
MakeCheck                     PASS      1.96 seconds
MakeDistcheck                 PASS      107.94 seconds
CheckValgrind                 PASS      108.94 seconds
CheckSmatch                   PASS      186.45 seconds
bluezmakeextell               PASS      66.93 seconds
TestFunctional                PASS      933.72 seconds
IncrementalBuild              PASS      209.82 seconds
ScanBuild                     PASS      704.36 seconds



https://github.com/bluez/bluez/pull/3012

---
Regards,
Linux Bluetooth


--===============6003030622134932939==--
