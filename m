Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482195;
	b=RGKLhPHo8rRnc/laSc3zU7W4Z0T9L0CrKfQKNDy1Dh94vUdjqf0OVrvakTySdVz8IwwB
	 uFsd7qD05egmSnXp8V7CetKoGe6PJRIvF1w84VqvzeEWg03YXwqR6k4EX85zJI87Xjt93
	 NV/HBjlzmbDFZfgwFggvt1qO1Wksh5NOkLTaOGugt989D5Bwvyu7KjGwcsFBpwkm79Gq1
	 VnfSAqjvVZV2/IUoKTEksR4n9w1vH2y5DSnO9kSoibxu2xTlCGnnFuXQP5JkUCUxB8tYM
	 cmci7jlWrM+M5aC7arYeNwqUV/fyEPrNCVhkfJjeGQTtsPglLrGebRVloush82r1+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=v2xI/f3TgwsSh8LHie7oBVFuvJ/9CcmgVBeu88tN/PY=;
	b=M1PPOhrxcPXv5yxILbQS+weOV/hsYMqmMbPlqwYbWRIdW3/nh7K3jGfyhweoHFoDRPqg
	 JXJETCHKBSO83jBeuqaGEov3R90dR43VSejhoaSk70CClGOVXaCxhS0shRns9UvMsaNPG
	 TNTVzQhEOUuk1wKMz49gynlQx8l+D3wFQADjvnBZTih8wFWfG1ZazoBx0Pns942jJ/1Is
	 P1873KGuFjocgWnbJLstBGYa+z9gRaf2CKdm09j4WVlGZ5yGEpmQUj6S02xe/ieL5Lhqz
	 nkrZDKgKcUmU6saZ54bp9reQWrIXx8CpW2iodegXwQZABfWC9D/LT21vELky0HQrxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWD1qpx6;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABF4606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 14:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABF4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWD1qpx6
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso3041072eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 06:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482194; x=1797086994; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v2xI/f3TgwsSh8LHie7oBVFuvJ/9CcmgVBeu88tN/PY=;
        b=cWD1qpx68xSb6O4R8es5Z0jUi5kPHq1GK6eLI/mhM0g5CUY3xRL3xSRkbyC3ytsS77
         ccibWgdcXAiq8IUREKYQjhnXjm2ti55DsFzaLxfsBws3Pj0JgW1B015TMwEpM+Tw3aNt
         bgev5la45FPI/naGdnJG2mK4JkgI1GSGwe781NFwVx86M1E68s2oLoVJvyUY1wwwQUJD
         AdCpB2P3Iiv/Yu+mltatsZ6vrRmFhR8hH2gipXe8v5tp2S7DEMe4r1NKLiAujg6WFgZB
         9NSP2PRkOeWsC+j1r0ZZ8TnbQ8zxsN7aAsG82jIEOZEUFmZ6VY9paS9jjsk5dk1hMVnY
         Y8WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482194; x=1797086994;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v2xI/f3TgwsSh8LHie7oBVFuvJ/9CcmgVBeu88tN/PY=;
        b=k+BAKR49lRLvnBUONtv0kce4z4zmlEFeQJA5Iiamf1E47JlgyMep7+kn5oiBCO8Cud
         hUk7UGltUCJ4rFnX5K5Ejy/KKQDIKLtCsgfDxX3hQMtLNLhUk8XWV05ZtNwT6HMtWGP1
         sE+tj418ekOexwjV5tr71nEGS4Kdx/Mb88pHZE+gEid4SAlenaUIcw8WdIybLlU29qae
         5O6UvtDzR+xt654/hQsgFV5gA097LjMHm3x15Gl7LNilWeje4/t+yPrI8ryb2LTOVBaL
         WpcDYO+afBmhS/l30CIgsr2WPJyaDVwxFcYNorTRgNqH7ZXEbgJaNReKqxpxh4nIaIZt
         Gesg==
X-Gm-Message-State: AB4q+uGeD16Z2bUvECq4dG710IAbAZWPEIJiI14a8NEHUhBhMn8Pg61u
	YqlwNFPZpqs5QoLI37cOklZFcnezELlelJNskr+kHVYcmPn6p2izlSSsUpDaWg==
X-Gm-Gg: AZFdTZdnJ3dZy7//HbjIT7sNiAuQwlY5/DsKEqgYbNQBUgEZ9lk+aaDk0q8BZvUmvhf
	ZcYuIYjutEYGNx0HZG+cRaO7vbNVePXqb5aBhAgHjR3x7tDyKKJy2HRfB+Hp0GQVhKARHwZzaDs
	c7ohnSD83rdMu4R/pb1osRZny4qMDqEsQmJdQflX65jzoQft4IvVUtbuLDELSWH7awxY7WOk1ct
	/p5BqT5ZmBIlWUCw7/Bo4PRs13f+B+CeJOHIbUsdaauUBIJdzdMstEjPZyTvpER4V7xmOGVutfM
	0IwTFGYa4OWwnaU9tO+tgxcYXTOND0pFYj7fuc5IJcP2CCrXaZJ0D1oP4KWSBZglOJacm77XCX2
	EcKVJyAK2cq+5nCQ2ELQlScKKMsSxJgMFVzVZwZrsXV5UlNdt1l0iYiZc77snqLqop95cteaFmT
	3GJjFPPTOLp8MxTPrVXZrgU6B3j+wGXv/+eAI1BTiSl0k4xnAvE/NqRZnOQuGsRoIO2H+mw9Rwl
	mg75DllYqUN7iE2fafRvGvZL9dW0aLdTpmBju3c87R2zqcGgipJylwdyw3V4T1T
X-Received: by 2002:a05:7300:dd04:b0:385:cf42:9b98 with SMTP id 5a478bee46e88-387521f7d9cmr5406919eec.34.1796482193732;
        Sat, 05 Dec 2026 06:49:53 -0800 (PST)
Received: from [172.17.0.2] ([172.182.225.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm19759122eec.24.2026.12.05.06.49.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:49:53 -0800 (PST)
Message-ID: <6b142491.41544030.1adf18.1c36@mx.google.com>
Date: Sat, 05 Dec 2026 06:49:53 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3923633849877889675=="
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
Subject: RE: [bluez] tools/test-runner: Add optional log path to -d for QEMU
In-Reply-To: <20261204-tr_vs-v1-1-3de221f96895@oss.qualcomm.com>
References: <20261204-tr_vs-v1-1-3de221f96895@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3923633849877889675==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232683/

---Test result---

Test Summary:
CheckPatch                    PASS      0.48 seconds
GitLint                       FAIL      0.24 seconds
BuildEll                      PASS      20.07 seconds
BluezMake                     PASS      311.92 seconds
MakeCheck                     PASS      14.50 seconds
MakeDistcheck                 PASS      147.18 seconds
CheckValgrind                 PASS      353.62 seconds
CheckSmatch                   PASS      317.16 seconds
bluezmakeextell               PASS      100.93 seconds
TestFunctional                PASS      1223.75 seconds
IncrementalBuild              PASS      314.33 seconds
ScanBuild                     PASS      1197.50 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[bluez] tools/test-runner: Add optional log path to -d for QEMU

50: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluez/pull/2985

---
Regards,
Linux Bluetooth


--===============3923633849877889675==--
