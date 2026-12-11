Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956014;
	b=Xcv0ItPeRb/CeaG8G/RfTJEoYTsj00UCkRnI9BIfTJeqzSx8VrvEFyGOoxzYPk8wVYII
	 QisWPvragrnIamP9JWzp/eRWqnWdzQI4I/4uFdUEFnYjUm/PokcQYLzJstQOn1OamnlxX
	 CfawAF+ZTZBiLuROC8r6GvJLSph7zbI9ZiJkdi207rg1eW4/XFl/wg3HeJmttIq1exLtI
	 J32IQCyE2vGWqeZkc9Uy7T1Pha2RBBTGLBaWTVcfk5It57QWXnFKDY4hDyDBEFN9MHaLM
	 mHPmO9BPDUNAm+JzhPhppnemCphem51x8+lmEbPn4ezR/Ccgp7yoXNTlePzfdyITc0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=xmin2rxj7H/BS0sFvAxszcaOw3hD4q9KnJFefCWK8/U=;
	b=2cOLv4q4fGA7C+JDUQ9OuhFPzJ6BsC52sCtSlmnIP2DdAMopxOhNdLIAwTUwKiOCRQGz
	 zJC4RQ4g4jHbFEpAhw0uNHt0lAFT7mQ8gxClObeexOcPiiGbxtEkkXVffLeJy8KSxZf/p
	 5kQkjSsJ1uhUEnjIUXdNwPYCHQA84dOM0Ay0tGSUOaruosPVAe6wyD2lNHE2qWIKvP3m5
	 fJR2pB794zXORBJJEIE0B6zbyowg8+5sZuUt7o8RCuMQZvn3OWgdVvCK3mDKR4u8gNX08
	 0P+xIc5hRKVh06MES90K3FLZ1AGwd0JBA0EHpjo8wJ45OewhgLJdLUoIARFKKLOrmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KioYWQH3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B249A606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B249A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KioYWQH3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso309507eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956013; x=1797560813; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xmin2rxj7H/BS0sFvAxszcaOw3hD4q9KnJFefCWK8/U=;
        b=KioYWQH3QvfiQQvVmTzmjuTpM1wmi7z/gZtqwvBtHB7TU7rcvm8sAxRRPtiOqEE0sD
         fWHCUxvx8t5Td4N6kBf0MGUG+vwlKuVE1c8myLyp9+YGR7eG2bd/lQ5CqkVuhJ8IhOdr
         /NxAsKC3a0SoNtDpY4u5K+ipjyBECqDfYoOuaitRJ4W26RkHhfWXeV8FDS8R6B2jzCHV
         RED5r84ObI//b/ZmUsddvefRvnFh7I6Rxwdi9NwK8vR867z1LyPUOhu5nJPoiMteuRou
         CelY169BLDRGBj8wP05nA+scYAkEodsXDIayneEsP7fHK4hXYl/FBsRoqeGWwEp7dEgH
         QrQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956013; x=1797560813;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xmin2rxj7H/BS0sFvAxszcaOw3hD4q9KnJFefCWK8/U=;
        b=SknSJukM8bSmOjlCE5tAO2Fx4Ak7DQ8MAETeKcdFedR2/7wfQQTsPweXSyKO7z61V6
         fDKzuhcyAfPbmnGQHxyufEPcSjLZ4VxzZCJeXkWE1hzaLTveVih2zgs/CeaizutzrxCb
         8WemF86zZWPlsM1jj50XkXQwtXLVTcDoPI1tPvW8iFHZu9gCj6DXhG7Ya04MaavAlnAz
         FHFqO7KSfwDD/VYq4H659h7Uaxtu44JG67grzshgLBDJ3hZRq/0SrqdMBzWTXZ89Io4N
         7Eg1NRKfYfAGrJ0TeypR54PWASl9HPIcIhjya8UNTE6wW4JJJsI3u39IwdNlmK17NjK2
         5zcg==
X-Gm-Message-State: AB4q+uHTwE84cSKlN6XIKSfgKX99GDgCQgSUO1z9OFC066c4ZmSouqvF
	4WOILenOrkfi0p08WJPUbeH/yXi2789T8qlAwYkxdSiMwblMABhdP95ypgNzWxdH
X-Gm-Gg: AZFdTZfoo9V8IwVPPUsIWApEgKeb0JNUWAS2Ar4OZmyp4iS5EIQ44r4QhwinVxPEVlB
	HhGRuhdYCCxTEItCldXH9Tk+VxUwQqntYW7Tv0c6JZInzf42c9gSSfUaMrwEdAv7T4IIwePZKIh
	vodbUAVlvUlStar7VPcTAChaPUroIauevzr3961TECKWQv/3urQ/TOMqVNUpO+4IovUzEcfpoBI
	TMmod0Jjm/6aKDToNn3CxeYbMdwihT3AblonXkeDxlfxdq4O2FGo49J2PF4rIQ1n47pV+/M7JR3
	AaQUrLmTY5UZc9RXwhxJhKcWioWT4xp31p2J8VajS0rubHFk84zKAn366XhTm3AU7H30KtTffv4
	SxG7wqZSC73uB4tSRjWG54594J/t6Ft0SMrHVDzF9qBagUI2fpyHLpeIL6HwYLYIDexwyLdZCT8
	U6nqH5Oe5hrY4Raeksm1p1A+DgK3teMnt6agS1xK8bbvC1qriTWfUs0ks0PAFg9QMGe3C9wn4Wu
	r0uvAvw938nyq/HXKW6JC1EFRg8hzds+rPU+iQJnbefhVu3gk8grANTTsbEV8s=
X-Received: by 2002:a05:7300:7f9f:b0:387:2e08:8085 with SMTP id 5a478bee46e88-389e368164amr1186341eec.31.1796956012649;
        Thu, 10 Dec 2026 18:26:52 -0800 (PST)
Received: from [172.17.0.2] ([128.24.161.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77bd117sm785164eec.26.2026.12.10.18.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:26:52 -0800 (PST)
Message-ID: <6b1b5f6c.ec2c7a27.33ed14.b657@mx.google.com>
Date: Thu, 10 Dec 2026 18:26:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9101404130698961650=="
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
Subject: RE: [bluez,v2] tools/test-runner: Add optional log path to -d for QEMU
In-Reply-To: <20261210-tr_vs-v2-1-c2d46a07d29d@oss.qualcomm.com>
References: <20261210-tr_vs-v2-1-c2d46a07d29d@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9101404130698961650==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238038/

---Test result---

Test Summary:
CheckPatch                    PASS      0.49 seconds
GitLint                       FAIL      0.27 seconds
BuildEll                      PASS      19.95 seconds
BluezMake                     PASS      312.00 seconds
MakeCheck                     PASS      15.00 seconds
MakeDistcheck                 PASS      147.06 seconds
CheckValgrind                 PASS      357.46 seconds
CheckSmatch                   PASS      324.56 seconds
bluezmakeextell               PASS      114.27 seconds
TestFunctional                PASS      1251.85 seconds
IncrementalBuild              PASS      316.77 seconds
ScanBuild                     PASS      1219.23 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[bluez,v2] tools/test-runner: Add optional log path to -d for QEMU

59: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluez/pull/3018

---
Regards,
Linux Bluetooth


--===============9101404130698961650==--
