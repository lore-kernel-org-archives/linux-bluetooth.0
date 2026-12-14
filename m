Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287100;
	b=FDWEUYFv/y3yrcbubKoeOdBSxvwSkTgN+MGNT1qGdlHMiZ8u4qv8jKF+PRcBmGMkpg10
	 b4DoZt5+f0e/r+EWozgdfaMoVoab0ng6BrAUIl5Ts8ujK3d9H8n9nU5mz1opCegg46BvN
	 F8+xazFBHzXWNwJIhDE4JN0EI9tW6m9o6lLtV7dhNrnXcKRACVxCK1pxgOLr5jiI5Naw7
	 fFYIJdgk3qB8pPtrYnaLvrZ6HkJnyt3j55RalET9dJMfFckv+ZUJQz1F1aQ8+5B3SDaRL
	 yUTssqpNSKS9QOS23IA4+qJy3EksffQGKzqlA/U73zbLFBw6LJ/tj83rsswbAf6p0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8xMd3Z+BglT6Ad7P9xUkg6+kqTAz1FwjNjWpEutbcc0=;
	b=5KrsJg3kCVJpa895SXsSqxkYK+6H5z7IRMjZbrGmvV+pC3yrItrmMQY7Lg89aIMx44vG
	 n+mBc/r3j08Jq3ZB6BA7OtMvaDBRIs99T3Y/QAstOxI/IOzje955qQ4EO4Qq4cT0Jaaq1
	 ZSgESTm9PIkl76bxSQN9yrnPDAhmZySvPIq6QcqxHvyCCk5+tfyYuFe2Kv5nNjC330/aC
	 xOzicQEvA788OlEUjYYb9Od5YphuP8mS+IyFhTt8Wri9GWVF6b09svUHCIDHLi4JkmZyd
	 ulJjhCykrqJ86Ww55ChED4MDJLueQ3ZztDY0KOA5qnhWgYVXCSC450u+RFLmYTuewLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pukNkkL+;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAA2606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 22:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pukNkkL+
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86156cf8a7eso412257a34.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 14:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287099; x=1797891899; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8xMd3Z+BglT6Ad7P9xUkg6+kqTAz1FwjNjWpEutbcc0=;
        b=pukNkkL+kZV+8t6eAIr8+UigV4+N9pHf5nbo9peM1gzCvU8noaYrBM3nF35dXwvp33
         eclVF6o6jcoxkVtEfZgyaiz2iI7+LfBhbK6emAAups4P/Ljf//RTuSov2b4e+ApTwt0q
         uxvyK2csgGVqHnZhOqadyyKuvuGB1X5LU9oZWAJoZ3Uok1UNJlpk3hCzyQyMKgeN9aVc
         DbJhuWknp0TNYP2ptBFQv/uONMiF54ByPlBBguQMPpKSUvT2gHauUiSFldeCJWmLjbim
         tgYZNrnSCFdveowRYVF1Sb1oQGalu9egir8SsjRV3rr+I90Awh65Z9/hSFt4oP6xm3SV
         wXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287099; x=1797891899;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8xMd3Z+BglT6Ad7P9xUkg6+kqTAz1FwjNjWpEutbcc0=;
        b=JgSn45nQ15QyudUH2xXuNY6sAOfsc6hFyfMmm3Fqww5A5abBF03Fgxym4cPnneBnNy
         6jLZBcCbTlAZ8eIxh3DHlExHEbffiqNYHbpWrgLqJgyRQ63TZE3ZyttDRLx2I+7/qYsd
         eBbtFp38G3gaFLvuXrPVQI0gRr9N0dDKOL+EHWsmPOjmZzrSKHj+qbZB1S+BVvY+W7Ay
         rStI/2MBR4SZPPAnFETZ8P4uxtjRp4rFPBxHa5atdFVYF2Y4HR3Hz7QZNaV94/+JZUgV
         V5idtzSUcVEaTJvKPSvQlN30UXE0bdR8UiiMw0BaFGmO27PGEjxA1CAPIHJ10/J7DWgi
         rBFA==
X-Gm-Message-State: APuU4Z+b+H/EAZ26EY0lAia2Q5ALdfx62MTtNDt8voD0NlX9wYIX8uYE
	zqLTSgAuQp/Dte7n/u6oA9W5tnditglE7hk6azFh5UeaHrwEll80MaW/Y3AvUg==
X-Gm-Gg: AZFdTZdlPFKIVwNGyKLMsuQHYxdHt2abMbgloo9v8ou7WNmN4dX2P70fJwzIt/I/2iI
	SRlgOdfTmp+0K32G6lEM0XC9l8N5Ser30RzNetbsIEShIcCN2yc+J71vjGDhVARtErHpS/s80AP
	uRanY6mX270Z4Z99hUidg7WCMfooPQMvEufKTggLWQNPecP/j0bNtnge5qDqziGqtly4TUSfB+C
	65xjtIui93HTr5wSQQfX2Im33qNyG76Djeym4vMCW3R9ZvQVy7pgUjt5U5AF9SkStqIbaybrbXm
	j7apc3FGvXIPbHNxG/BHYNVFm6TZVqHX/ZkVI0gXJigHuA4ZvLzqwsmoA5/AX1ROJUtc7vcES4X
	0SnPma6R3VpPU+ZRnjfsEwBM9QifMHyhaGA19C1uahGNjl5Z9aITfjHeDAtKkrgj4nmtoUJpBry
	+XePIuUrXobbRCMuvlPGiZZ9BsTRt6ge/DHi8YaANOYSwfRLyYeCCCIFzqUW/8doK2ZDfNwxSHc
	3zLt+mmRwhpsq414RzBR6XRqfHNDnvb1oX/FxpwiBFqJztL9tTYFln72FHjVg==
X-Received: by 2002:a05:6830:3497:b0:862:c9e7:2d9e with SMTP id 46e09a7af769-8654b661afemr371704a34.2.1797287098938;
        Mon, 14 Dec 2026 14:24:58 -0800 (PST)
Received: from [172.17.0.2] ([4.150.197.84])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961dd837sm81831a34.19.2026.12.14.14.24.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:24:58 -0800 (PST)
Message-ID: <6b206cba.ed0b4dca.13c0b8.1a3e@mx.google.com>
Date: Mon, 14 Dec 2026 14:24:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0829321569921920778=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Discoverability across suspend and resume
In-Reply-To: <20261214205026.1370609-2-luiz.dentz@gmail.com>
References: <20261214205026.1370609-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0829321569921920778==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243450/

---Test result---

Test Summary:
CheckPatch                    PASS      0.76 seconds
GitLint                       FAIL      0.55 seconds
BuildEll                      PASS      15.65 seconds
BluezMake                     PASS      207.41 seconds
MakeCheck                     PASS      13.10 seconds
MakeDistcheck                 PASS      118.00 seconds
CheckValgrind                 PASS      281.72 seconds
CheckSmatch                   PASS      208.26 seconds
bluezmakeextell               PASS      72.31 seconds
TestFunctional                PASS      1025.77 seconds
IncrementalBuild              PASS      219.22 seconds
ScanBuild                     PASS      693.92 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,v1,1/2] doc/mgmt-protocol: Define discoverable timeout handling on suspend

1: T1 Title exceeds max length (81>80): "[BlueZ,v1,1/2] doc/mgmt-protocol: Define discoverable timeout handling on suspend"


https://github.com/bluez/bluez/pull/3048

---
Regards,
Linux Bluetooth


--===============0829321569921920778==--
