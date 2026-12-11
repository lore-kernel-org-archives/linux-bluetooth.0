Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010079;
	b=VbATJ4iojffnr+XgbE8tfZePLtM49sLu3kzeSy+VHTVdzmp/JBrN2AXdiTJ3tFA2fAVi
	 vQmnCIsl1Z82d/+BLCCX33IAv2U8+by23FrgPYKbmMlxT5NhrQy+0dLb5zIl8LdtdfDF9
	 CDoYKQPYDANZuuizzlJJ/WW1NPoXJ7prrBcX97Gg/U/KJvtbLlBpPODsWF/FIpKDb54i6
	 a5ulGHba84L3O+aX2fuGQVzA9CtDuQvi3270zk6lQKzu4L8g+/dotrGr7cHtPlxrCRwHs
	 ZzNFkS2LFONEI1/lTYAezKHUAKA7kSJkHOhlyJMkr4zaiWuY/Lck0BOdJ89wSHo03cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=A0IsXBgScfSQdsO9582ag9053T8G2WVfg65m/Ah89Is=;
	b=J0kTO8S41leZX1bSNMTkzihqRm6IcBKYbF9JocUS9smrHa+9AjQNqBC2eMGI4o5S2Y86
	 zoFbZz5Zke88oxad6i8SKS21bju17UeDyDfaB52CNKlwoNMczRvZZlJY+diYgRtVfgzku
	 dgjtH5gfQ0UePJHPwEZTvGGGeLIA7WdRqYydVcxkQ6RmV/7GqCb7Z6JDSSfGB+HiafFs2
	 zEsnkQqiFA262YiC2SQhyvy2AZUbfYOF/9ob3upOQ+K6HOqMRAkZgRIvbx0LKwnc5BuRi
	 nVDSOPEcr3bsSd/Y/v/d/77wq83DZQhC/2iIvqbJhnwDb+8piKdPzPVKXI6GOYGJXIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzaBlvxv;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6DB606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 17:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzaBlvxv
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so1697285eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010078; x=1797614878; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A0IsXBgScfSQdsO9582ag9053T8G2WVfg65m/Ah89Is=;
        b=KzaBlvxvKhYbOZgJTXPPAvEbQj6Iy/FunaDqigTD5fUYip9hfNJsnVgzVfsq1NwK2x
         DbjcnGuxLmxy14Jvof5lKyXb58DHwnh37SM9uhXWnLxNocZjwbVDeU1TGfP9xFnr8KkY
         hHOh1uNIwy3LOIdmwN4bM0FSee0sYWrCTtN4PGvg5fc1qrFJgy0S9Pds6RHQW3RnGWbS
         7rgpPnl5wPFe5vvZA6NQ2/KEVdg9XInL2Q4Wc2YnxkyqgkKPn6MRo5sw5h02ZSDsfVaj
         1z/fix/TavQKq0wHI9sWAYqCUiEL38wdbR76shPnUKln46OSiODmM5iNhq87S3xoGnOV
         bKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010078; x=1797614878;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A0IsXBgScfSQdsO9582ag9053T8G2WVfg65m/Ah89Is=;
        b=IOUPb9VM5j5pCu622V/LPiwr5SCPrWu019coo9o027lA72xguwpTDjfJcdIGwkkcZs
         vjN8mSwBmrR7DAO2Udegvco7wtxqRtEAwQtpEgaCvfNTqagqxzFP7nJsGOyhNk2NbHpR
         lKWE2ah1maxA3tlcTq/DCTCZO16ZXsgd+WqFumw18yFTWizmSSZ1hnzP24wYc4x+/KG2
         710ukahSCVKQ7jO7c6c9N1k+6vBNQ0Saghz/R/SMSz3tgVq20EK0QB5tA+1XT2zbnDzv
         i5q7VOq6wJaqUPilMmACAdjpyJUU+h0GQZwc0TPvPBf3v1Kq/U7WWIS0CWRvrImm6unJ
         0Wcg==
X-Gm-Message-State: AB4q+uFibDjowEImBfNrX0JvEPYjZdP+GcqQZ/aJGm+C7GPhj3duxWfB
	91zzwXdDAUtZ+zeILMTXaESWaGthqc7mAPfV7oD/0oXsqlIzDWdLlDAFz6yHYkSf1rOV/g==
X-Gm-Gg: AZFdTZcvlOaR0/i4F0Q1BnGlD1zCq6YS6xIiGw2FwOf+HA3+ok0m7UsxdScc5EXoLLW
	XzD82a/m+fSLU2jmZj8AYmXIvhI9LsxXwva7yE7RyyvAz2FWHL8uX5IjYQDueL0aGGfi18+aWd4
	i4rPxgLx7aAwe3IEQnKo+0G3vP86eQNnVAmhulyZwCp4d/+FRYvZR5lK+LhDHpUVYOj4SxN+ZPK
	1dtt/EG5RHFKyT47bjvD32tX+dSaScgT77z2ZiSwlyPBgV07+Aq1GOzXY3Ab9ToD/8xmmlUzTzO
	vkqr3+fHpQsDXq62yjKpp2pZ8sbVAW1d3xJqyG+zTRnGkQlTj75uBo7R4HselEQGDF9k9pZz3P9
	Z4vC+6IxracongQeMzU8H/5jMURQXZTaFl4c94thaz55psW7cL07XtT+VolJQdzwlMV6i6IrXNd
	u01fjgsjQN2MECiA3rlQi51yhDMp5lGNl5ModTX42dHUcy4Fq1zRsT0EG170Lup6bQlZByFkzNK
	JqHGUS0wvUoZe7EpZV4CNHEX4r+2XMiPPwhVbUsUWG+QTadfLh4pEHmuh91H6UCgBQX5xaLht45
	XUNCsck=
X-Received: by 2002:a05:7300:8191:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-389e35db7damr3234807eec.6.1797010078068;
        Fri, 11 Dec 2026 09:27:58 -0800 (PST)
Received: from [172.17.0.2] ([20.171.38.213])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d06csm7837887eec.15.2026.12.11.09.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:27:57 -0800 (PST)
Message-ID: <6b1c329d.f7c117cf.1eefff.5d0b@mx.google.com>
Date: Fri, 11 Dec 2026 09:27:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7923589369388285617=="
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
To: linux-bluetooth@vger.kernel.org, nolan@i2labs.ca
Subject: RE: Fix HID connections refused with "setup in progress"
In-Reply-To: <20261211152520.12191-2-nolan@i2labs.ca>
References: <20261211152520.12191-2-nolan@i2labs.ca>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7923589369388285617==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240126/

---Test result---

Test Summary:
CheckPatch                    PASS      1.24 seconds
GitLint                       PASS      0.90 seconds
BuildEll                      PASS      16.15 seconds
BluezMake                     PASS      238.37 seconds
MakeCheck                     PASS      13.82 seconds
MakeDistcheck                 PASS      122.18 seconds
CheckValgrind                 PASS      290.59 seconds
CheckSmatch                   PASS      241.98 seconds
bluezmakeextell               PASS      79.31 seconds
TestFunctional                FAIL      1112.67 seconds
IncrementalBuild              PASS      245.05 seconds
ScanBuild                     PASS      873.43 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts12-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3031

---
Regards,
Linux Bluetooth


--===============7923589369388285617==--
