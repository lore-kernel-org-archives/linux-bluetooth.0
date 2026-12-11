Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954461;
	b=rn3/uVzTcr+QMsTlFr22iTPJWH/hjwynHLkS2UsVcbxelE8le3uTpN35P3X67fbckeRp
	 qjwqHhsbHPefIwFbyW3wAyiHYsAhqQI9xrs5dUFUGnYayRdJvTKjwcAnOZReuw5kvCjWe
	 ifAUKm8j//sw+BclBRNXpdTijbGQodH3uO/XnUUr5IZRwtHz1RZdZawe/Ty/7DJNwkYZs
	 KrSCE2yXN+3uZHfkzo4+D+hOmV67t9OVeUw3HKaQFYeKaAiDIEt4L590C1aG8r6m1yPQ+
	 7P/7m241N9l+5S6/Ktmiae6ByLGl19qRDGMizRC607liN4MEuEFMx1GwrWGyjHJ3Tcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=CBHrqHoYKzXU7ymcw/44+nZDf2lxKYbF4V4VjFRo1O4=;
	b=nmv1GjwS9vPgnavNgZwu83Qk6WPATbct7okSaN/ZFMkiJtW83dAV3h2rVEpMlADvF9H5
	 Zi4LIG17o8WkARiPPAPFmGlP+6p9z9hkbiYctDGLOUsOAEA0QDe73b02B0nYZfo79ZTpL
	 EVBwLlM5NYLSy9MODP9jZ0+32pdleAAaBNSYzYdEt/dHzNGSe1nq5x5TCa+LfSQKXV1yy
	 d5diMDyy+tAMii8OO19IZQrB/h4gRGumOXs2OdhRmDq2C5ptQ/nW3qd6RXjeYt3PYB0cD
	 7yLigo+H9V8lmemJwPLkdJ89VhpiB0nz5WqbDhwp1urdcY6bC34AuSS7dk8P4e4PsVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZ3+qSne;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFA4606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZ3+qSne
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4932b13c4ccso179636fac.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954459; x=1797559259; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CBHrqHoYKzXU7ymcw/44+nZDf2lxKYbF4V4VjFRo1O4=;
        b=xZ3+qSneUlsVSQYgEYwMlxhhblJaUUlyy8Ex9/OlcrsDqRjxlCEbiUUxJJLyBtvcEu
         B8CjIk6+HXiPpKbNa47oOkmIihJJrzR0nXVpzrRr+GwfHmRbb8IYfPwJ97P2BaPolPC2
         burf/tSeywSo5251R7o3f6EtJdZrf5N68A4xmRSBRCUNfQgktoE/3t7avbqeo/DQNJGo
         KFakVlD7wN6K5smwcp8YgfQcS8wdzYk6rVJ4WD9TrvZgPVV5c3Hbj6wrXH7i0xNxvR0U
         87fwyagu6lXRuXWenacsXdkqfjbpnEMZqBo/9WMKcY8aI+o+GhN4Wr7195mcALwk3hI3
         6LJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954459; x=1797559259;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CBHrqHoYKzXU7ymcw/44+nZDf2lxKYbF4V4VjFRo1O4=;
        b=H6ApqvQbHx0Fum6RM9G1/i/WwRWohzP6Pq1F4KTzYyV+7abo51SekcHf6WlDI5mxfm
         mhiGEJzYSSBQOA/6vDe8q+sEJDTciekqYH9UqhY7kkZ/0xRCv8wakxiGlRRFKtPSsNzh
         NKMLWADs4NLcIExKG2z3ectVv3CjDRR0Tkpj/spMIGAbW9YKQX1XSMTS19bZIN6c4+IK
         8TFAICzpg4tkci4LEB/AHxAicanQwdLLSL4LYzI33xoUUJ10Ro3H7nuxWKfxXqZZrFFm
         RdSL6CDtro7BXqQbT3XRrd/3FQ5kw4YqQpjtkttb7v69/s+aMs04GCk+WojgE20yTjAt
         RZSQ==
X-Gm-Message-State: AB4q+uG8qWJrkuUezw483o+BODU3tJgADs/XdvYgQ2ZKGPKVqtbPdTie
	haaH3S2tiqRVxSHEI5LaeCgkSb329kKIV71im3tf1PPN/vTCLv7E8Z+XJTa2LVnb
X-Gm-Gg: AZFdTZcr9G6zDDVptjFb92nfvHKIuO3U3syX9nolFDR/Wmr1rQ18TL0rZXqg3YlUKNF
	iXOvRwUhciLcKpiUt6UcNzfDOUeizvwNCyJE7UMv/YFHY6h/Y9GCYXkUaJlE04pXCPOk0Dw5+JV
	MZTUDuRp8WJk8LExtmfgLTjwlA1eAMjkn0A4EnccqNhsT2Iw9bZLB5ZzDO3bU0q/yt5CQu3Hcgt
	9asoGnznmabuXAT7OZNtR/pVl2EhK0RWF+q4EqeT9afZR1ZYGxAzAAHK+06uvOGkAef2eDZH5k1
	UwyN/Xe8Q++LBDfXWGIWH0pnO8gjgvcNkmkv1F58VD9nwZjUsktxwchN+pqzRECcdptiinD4yoe
	SCgBR+BiCOlHLk+/FK/AnVoTCfSGbwlxLgDWtgXInDT8tOFyQXmzc90aZWHQo9Pmjn52YbLEQqV
	fFsmm4YMp/9UsrHrftL/BfSaZ4fm/jHomWwvrMl6tWekC6tozL33PzlQ5jPraP0m3MS3l3V+ElF
	dDF5C2UZmfHT5/DxclfUXPb54QxZIlUiqshF6zzcbYwfNmOHDftNREB53rKTDi8JA==
X-Received: by 2002:a05:6870:9721:b0:4d3:723b:72e4 with SMTP id 586e51a60fabf-4fac71bb50fmr959952fac.62.1796954459297;
        Thu, 10 Dec 2026 18:00:59 -0800 (PST)
Received: from [172.17.0.2] ([130.131.214.199])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4faddfc9738sm778203fac.10.2026.12.10.18.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:00:58 -0800 (PST)
Message-ID: <6b1b595a.5986774d.126dfd.bd91@mx.google.com>
Date: Thu, 10 Dec 2026 18:00:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6658572424663233318=="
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
To: linux-bluetooth@vger.kernel.org, artu72@gmail.com
Subject: RE: [BlueZ] asha: Unregister endpoint when removing device
In-Reply-To: <20261210-asha-endpoint-unregister-v1-1-8245d288c045@gmail.com>
References: <20261210-asha-endpoint-unregister-v1-1-8245d288c045@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6658572424663233318==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238882/

---Test result---

Test Summary:
CheckPatch                    PASS      0.33 seconds
GitLint                       PASS      0.23 seconds
BuildEll                      PASS      13.42 seconds
BluezMake                     PASS      179.41 seconds
MakeCheck                     PASS      2.66 seconds
MakeDistcheck                 PASS      104.66 seconds
CheckValgrind                 PASS      101.23 seconds
CheckSmatch                   PASS      184.34 seconds
bluezmakeextell               PASS      67.97 seconds
TestFunctional                FAIL      996.27 seconds
IncrementalBuild              PASS      208.02 seconds
ScanBuild                     PASS      619.44 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts12-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3023

---
Regards,
Linux Bluetooth


--===============6658572424663233318==--
