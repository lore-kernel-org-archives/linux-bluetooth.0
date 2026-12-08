Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764795;
	b=1bo1Zi63TDk/oLMFljXajiJFwuPwWz10pzTSZCo2KUtNzX+t1JSeWQI7LTcfKrgo4NxN
	 UkiOpZvXy6u2dTTOGLu4bwYARwEPozpSYD5OK8QzGCSO0oxHHBIn3eE48dRkXOKZytQGz
	 VbEf3ZBscsEIryhRwAvContApZJVxlefTaxNswZFUil/owERr8NxjZWbgS4JvGtzcIPSM
	 AJqdsB4hkIHK3Dfpb1A7uJ6x9WdNkCYB+/5XiHXJ9C2ng7frAUlbsEd7aDSC+18qZdmiR
	 yKo/P8YMNgmfNYB+VQE5tfYb4ZlEqq6f6qcds+vU3KhM7fEGl2bjUhZqYxoTLdRAyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=JKZvMZrINUJS/4dVHX9BWiUu2dmsENbuBhM6o+vG6vo=;
	b=BtOT40g2qF5mqtNPmTjYyjbIe+1xPA81KyYTNzRYFXFNFt7MfMpE5ZXfMBRMQHUfIS4g
	 eCOtrDGp0P007PSSz7GFnLyfX4qN5U0GO9m92x6b7uxDtagZXSaulka88cbMPp3de8Yvu
	 49A4IaKvmVkO89UHNhJgOfZrGVdUytoH+F+QMyHUKEAYxgoSgARZn1S5L6n7+MzdQ0y8Z
	 GBuXgDEQsGHWVWXolQnp0T2SW68vJiyqagVMt2RfCQ8TeB199ZpXjWUobi2Ihx+i01rIx
	 hVbzSeOEYgiQH4r9d+feHLxnL5ZFzywOaViBK+18oxzkPKW2/2zasDeXLFjNdioklKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3VsNR3Y;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1D1606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3VsNR3Y
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-862b3938d98so63996a34.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796764794; x=1797369594; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JKZvMZrINUJS/4dVHX9BWiUu2dmsENbuBhM6o+vG6vo=;
        b=o3VsNR3YkwTGlosjT1NoHAhcJt/+Z1XW6O5wfJ1FmDfOKa3WSNKn8GNoo4PRvNLwEl
         cCQiAzUJvS4I45zTfWeto3RNcvwUUgZ/ZcrJT+PVmA8nLvT2W14MSGHfHS/MrOiwXAgX
         XLkDJ6Ko0QrVycXc/nh32LEvMMXzwrIbN3WFDGj+k7jXp33A0ZrHYHTXzQVayJgrlw7R
         scXx0njg/ycilBGVFyfiNCP9QvzZdaI94PZ0Ac4JVH76rQ9lk2M9KnbnASmv9Pan/JEa
         pwsJNUUQvFmLRMuE4tc3wtMiywktqke+4IyGftjaPzesHeV1bVVLY8r1l6K0g34OpRSf
         jF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764794; x=1797369594;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JKZvMZrINUJS/4dVHX9BWiUu2dmsENbuBhM6o+vG6vo=;
        b=qIFZ9Y8/johk8VRn7mk0wMUdbHYhUX0euShxMdDXvkcSXWVYOEbC2any7hDZcpQDx/
         0ga0fEzYsnCLO3l8EyhO0N8ICe510X1tzlQWOhHP6pREF16mQB4kYSjJ1v6u3tvNMnoR
         UpYretlHUEJKFs9DJPs9G93BTygPVocopXZUSFts7NV5PVv4zHxeGe/ab9HJRptF6L2/
         qwNGz85YsDFc6NHR5BIurRWD0x5kJ4pJUmg7+it43JqDULrfhaYrUbnUxAxuGuB8l3F+
         V39q2B7OGN6BQB+TRbkAu6ZGMPnGjh0O+ctorwehUbAJ2vwU7hpGOoprz4ESqX736zdP
         Pdxw==
X-Gm-Message-State: APuU4Z8YZFkoaYcndc6oKFI4oaiBAUbB2yB9ddHfdEPaNmb7XXzq+so3
	slEBqKz12EWTy9Tzl3eDOjtflMgz1rJGhDNJvXc8RVNZJmOXngx+wy8S/7UY7A==
X-Gm-Gg: AZFdTZcUwZGFrREEEUR+D2s5hdVnGDi0syDOYWHvuAJCNvv38gYjYAYGIL1pThF5Ta5
	R458/Njfnsnr1HCr0n0ZOFDyN5RoZ9TR33Ls/iJ6EgaiRkuvxgi7DRSUsnV1M0QEXzGlnvf0vUY
	lzPYQjlU7WTrZVTBnkhzPUJAFk+5YL1DEaPKfW/vdr8tOsOgRjE1IpgOClkmP8AAy0FWOZAfKcx
	VCMyIpLzJgW5LAO0L57Ak1C5j/ue/GYY2tGjskno/ejFmKiWp1gACpNPtopDQvRsxFOPiVwYtn+
	x/Ll7NQyIPzMUlL0rE/1xxDL4aPXEU2oZe7vhuM36M6B1HFHCzEFT0EPizM0roP5QDk+FOzwe0I
	CVLgULiezjU/I0Ktw2qz15hp4VkH5GiPjuDU7SSH20jhV8lAXXIl4jt/Fkn6Jw9zk2TRZueGeGK
	C6FrpvF5fY8l7LmSBdEJ73i3/bRSk0HNqpqWbT57DU1UKhjezziMWUJK2dHK0LF9SfG6v86tmKm
	4mb3tg6ouOK+Lcc26qZrTPabf7N2owklJhwoeA+alNBhaw5zfrqWZjJwQCec4UN
X-Received: by 2002:a05:6830:2701:b0:863:acd7:a73b with SMTP id 46e09a7af769-8643c484b3amr448853a34.22.1796764794131;
        Tue, 08 Dec 2026 13:19:54 -0800 (PST)
Received: from [172.17.0.2] ([40.124.154.168])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d96c8aasm238322a34.18.2026.12.08.13.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:19:53 -0800 (PST)
Message-ID: <6b187479.dff45fae.232047.4666@mx.google.com>
Date: Tue, 08 Dec 2026 13:19:53 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8882362311813947429=="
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
Subject: RE: [BlueZ,v5,1/2] device: Run reverse service discovery on the bonded bearer
In-Reply-To: <20261208135755.2128625-1-simon.mikuda@streamunlimited.com>
References: <20261208135755.2128625-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8882362311813947429==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235741/

---Test result---

Test Summary:
CheckPatch                    PASS      0.96 seconds
GitLint                       PASS      0.48 seconds
BuildEll                      PASS      14.11 seconds
BluezMake                     PASS      186.59 seconds
CheckSmatch                   WARNING   185.51 seconds
bluezmakeextell               PASS      66.89 seconds
TestFunctional                PASS      922.44 seconds
IncrementalBuild              PASS      233.11 seconds
ScanBuild                     PASS      632.04 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/2999

---
Regards,
Linux Bluetooth


--===============8882362311813947429==--
