Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955282;
	b=ZpsIacw+xCUswpjLXviewxbLTTKvRLm7LNXqDm+6r8SqscAu+I05POLD1CjKRxyJrAMP
	 dxse4w+rFwxtDIue1K+IpiDqhIK75P27yfYaJC8QJo4NB7pSUvyfv+rlB9//rGDKE3Ysf
	 P1vrPlSVyJiYA5kgGD+TZHg1dfUygJqqsyPjl3YejbqDh93d46EUjeiho+U5KxRK1BreN
	 sPSGiyJKvR04DQ+RWBxxgDelijt7e9/RrWXiu51WTM9gdciKgR92FKM35XPWIRFnLV3FO
	 qwK10SK/HKLF4n3En88K1CBclwthw5SP+YqXw7N4TXXfTeZLConkb0qQlrLuvoUvXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4dPA7ITwfxVuNC4SyUjhrrW2cAzkAOSQXpb6U2WEhag=;
	b=HHNizt9v5+jfSOy2GjVVOQIB6kUerDW2K4ZxFqvZTYfM8d6Oa8bawEm4WtPqq+jLNGqG
	 SUQd6BwgsiTTw5x/OtqdF8eYmWlvzT9VrXfrCVIuiHZRMhipjHJ1dDXnqzNGc2QyP0kB0
	 EAhCyDTssouKwo7sKKGIAEk44VP4q1w3S4jvdDWAjzAvQbulUm+fvkNzBBqsm4+Ut5n+y
	 LV4Z3GCXLTI/npyOgUwQ0WEUIZKQaRVUX37aX8FUZkQY2Q0LM17KoIKKioxatLiEznoyW
	 d7Hu25dGdT76HqgSlt4NLLdHNGrCO+3S4KE7q6C+wK7n9UT7qfdS7xteXzEDzss9AmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mv03S/g0";
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0655606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0655606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mv03S/g0
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91f0274f88cso6035946d6.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955281; x=1797560081; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4dPA7ITwfxVuNC4SyUjhrrW2cAzkAOSQXpb6U2WEhag=;
        b=Mv03S/g0aR+c4ThpW2CMxOllvv/UDibxpse63ZBiSXuA3Ie5yMXXijeTx4dj/CtwCN
         gxvL9GcJwwFbnsD+kLVGdOlYYCagCtJ/Mgk2XASNIZx3lPzUWpcA6uxovSiXoBiUWvXa
         Er88/gPH54QIUhkKO88N7RMQ66yaykEEURXig+MSbTe0sEny28Vu73umafKYj0Tr5aFs
         /aTMEZAC1hhb8uTW91g13N4jkXwJX10ziRjwwzWvnMNT+B/Yo8yG16liTJBgeFswneBp
         28RAXv9veNvVVHDJfYKvCMDOIYYBlfxFoG/ZinfazeP5kuKAJSjQdv5Tbh7Aihxfs1C+
         AO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955281; x=1797560081;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dPA7ITwfxVuNC4SyUjhrrW2cAzkAOSQXpb6U2WEhag=;
        b=i6qTJuZ7sHpapc9sxtxtDii1+L0xZn1N2b8wFgiFknkSloFIt+kYMc+kR2Ij2z18oF
         cuWiYj8vH+KHAmPKmMbnzMf5GC0srdscPDgYTiOsRCzZLMSGzhf/kJSoiVUWoyx+yG0r
         hu8YCe1gXfQ0jdW/BwZRj/urTRYwIrTF8GZzLWuV3B7t6Jo0YUxvDQIQVxZcW5OD9dXJ
         8hfG5mi8X+Hh2fWWss18B0IjqNZEaJPhvr69ifNHHTfCXrVchRr+nRT5B1+Ji9avnMnT
         ujwXg7zZxmUbqvTFaBUS6lJ6ehZc+WKpAUIInv5Wcr2ZHFy4imr/FWblonBoVqhLFWFy
         uR5w==
X-Gm-Message-State: AB4q+uGkz3nnKnT6W5YBxDneQuShpASA1zsROYJKF4HEfKBwt921R+zC
	bobviOhg0Z3LY/juPbRFEPqxlMbrSNW5sRj16b54RIdIBG5iG6cvW1PkObnplFze
X-Gm-Gg: AZFdTZdGpf9N4ijVArS7x8hyBV2Hvs37+vIaZJ2wiA4ibOhrk6tyuQUDkQbipMhERqW
	nPjB3BGnuH4NOuHJqIx7wuFpY7Mhf6PxTMo4EOtOmYoUCm0joJaae+r22lxJpZIRyAyx+OGKg3B
	GTQ52QnM9Lt2G17yewbDJG38CpZyXQ6ejwN2/naiI8HCNM4ARwzurKyX1Fjwtj6SlMMuS1q/VE7
	8IuRg4BPiHxGYej3lLIpnHc4qIrehIj6qWwLAyXYiULUJQrEt24pESFsB6Q5AAfVqtVsmMjVqRA
	mevQj1dhiZSvNF9pu4K2gNsOw/ZONVmowrn8IbxCozzobB960C+SS5KkvQ5rGpM4hjWdDsW4/4v
	D9xAMlba6MV+/A6AFJbQF2NxHrRw01sizLDyhTvD1DijpyidbnF/EY9pVwxISvOkC7De01DS5eS
	8CmMX2tRst4Za9NyR3yIU6ZejaJPDrOGqlntTNYILKGbJt/BcdkLHMyJxPiQDSbKsKZoUI67Iji
	fZkL7Q0FVygU5n+pjnglb8wm8gyNhOCC6FCccV0QE/j8ZOvWbfD4rLd+dARuZlt
X-Received: by 2002:a05:6214:5c03:b0:922:4632:114f with SMTP id 6a1803df08f44-923e57154c3mr17004886d6.47.1796955280651;
        Thu, 10 Dec 2026 18:14:40 -0800 (PST)
Received: from [172.17.0.2] ([128.85.190.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3db13dfsm9599216d6.2.2026.12.10.18.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:14:40 -0800 (PST)
Message-ID: <6b1b5c90.ef491db3.174eb5.e435@mx.google.com>
Date: Thu, 10 Dec 2026 18:14:40 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0749950572580401756=="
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
Subject: RE: Auto-accept pairing of coordinated set members
In-Reply-To: <20261210203423.3800647-2-luiz.dentz@gmail.com>
References: <20261210203423.3800647-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0749950572580401756==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1239042/

---Test result---

Test Summary:
CheckPatch                    PASS      0.90 seconds
GitLint                       PASS      0.62 seconds
BuildEll                      PASS      17.04 seconds
BluezMake                     PASS      239.28 seconds
MakeCheck                     PASS      13.86 seconds
MakeDistcheck                 PASS      122.20 seconds
CheckValgrind                 PASS      294.73 seconds
CheckSmatch                   WARNING   244.66 seconds
bluezmakeextell               PASS      78.44 seconds
TestFunctional                PASS      1076.01 seconds
IncrementalBuild              PASS      235.19 seconds
ScanBuild                     PASS      891.04 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/3024

---
Regards,
Linux Bluetooth


--===============0749950572580401756==--
