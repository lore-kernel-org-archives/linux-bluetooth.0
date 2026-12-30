Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629282;
	b=DLR9lKSgU+0IOxD4hyxV9ueP0648IrgTVpaaPEpjn3QwFiSGRt9rB7VNV8MWGJ+MzNu0
	 yd8ry5RmSMzO8GCaRMFR7b2j6PIKf005xVkUhy9N3/KoYvLDOTf7HIn8eMBuHemJ++owb
	 nyaJG4veKeX74ZBlFbRkk/gIPIjuAPFNkgAEhbMKXAtAzMJkk4xlcxFyZ5S6NXLXSDM81
	 OfRY20MWxi6kTtb5YVNy0w9fHQnQOjoQ851hbKIn6IENAZzMU/QyeEIszBmG/qgXSfLbE
	 oncurG8zyyGOeFeupt0JTgwvT3PLmIYuq98P5ur8a3/YyHnYXyp5awjzWKSFQ9AIgRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ud4q1E/U8QLO98jUMSTLrE54AfVzkrPBeb8rhGtVd9o=;
	b=qUmWMOhv6RPRO3TIxallgoDl0dbkxWnLWrJgu5ZpUi2EMhS93u6t+6NbfDHTp4qmN/0+
	 wQNI0cwJH44DneB/2BHLiHlr9l4BgDnznLQBn9YM2d2cORKCJxBleTlfjoJ/tSctV3c2Q
	 zxWxkfE6q9Cm0u7P/v8/+eeldUMwSKV+DY7uh4kVPM7lLtp6LQdYfiThjhfU1WI4UHXD9
	 CPsl1fM3L9gtWVLD3JyX4E0NjvSpJUJYJaF7Qa1a/Xcaoua+yJEZpUxXofRMlnKubWIpY
	 Du9ibul6KjGEArCsIEoR4y5QpS8vQHcv/N6La8VHc229DkVFpIadjuKQf/sXbXscGmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hN6gOTzi;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B4A606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 11:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hN6gOTzi
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-6df5e315bd1so8586389eaf.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 03:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629280; x=1799234080; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ud4q1E/U8QLO98jUMSTLrE54AfVzkrPBeb8rhGtVd9o=;
        b=hN6gOTzitDqyYLLoO1DNuIkJxSOwiuo5+K4EpsqVoZ4+qF8Pcka+mrFKVBtpO+jOFe
         rMbt3Wt6FYkkbD3I8kVdYP560btk8e2+O5pe3IubFUOvuDZLtzdtXZzthPeQkB4ERLun
         zjqNWn9nx5NYujtv0KKgwtN8nR80+RItM4JkPN+JLgoF0OFcSBWh62YOe0hE8KomFYZ5
         /Q8/BHOh7FFk5giqkXfD0du167CpM7hfvq6JmoKCzE3mMQkmfKCi2jmNx/zUjCDGlC41
         mZ2GbGNW2mooFfo1AA59r9Vs+uHyeqHq6Fiv/KI9fBFN4XFQoJOxbUW6U8+svoJ7sHrI
         huEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629280; x=1799234080;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ud4q1E/U8QLO98jUMSTLrE54AfVzkrPBeb8rhGtVd9o=;
        b=kw2x2rlo3WGKTVdj20pN/Fg4Z/rnMonHjoDHKk+VCod6RZI+yRrVrla3g8IzM8trqJ
         ElifnUZsJ0TDwKXJFkeEnaMOh7NYTfOSCue5tMfzYjle4ZL7znEokSfQ2pNXR+UgL104
         p/3p1kjFxG0Jn9CWGNqdWkYB/YJBohp7iTTQVlRJEPJ+hgAVLTNrDrDHf3ROtMJcw/EN
         iAxhZIDn7yZc8BJ58U++q5g5U/6AyJdqLA0qAETtSWbFqHDkS8uGeeTSlhG8ZgHxIXOj
         FxuoLTHvNprgeQz+sppshH05OeHzU4jViL1Zghi0SrJ7+NakPkWe/suFP9pcja6AlimR
         ZNgA==
X-Gm-Message-State: AB4q+uHOP96pgbWtKeNRbNlOWXBLzW0rWyxa9/2ugWBUpCb/gzpoqNJ0
	9bje0k9B0Gyrgykh9orgamCiwKXPQNa7ZEgQge9mWukecyDSR27Kdy3CJdf2le/9
X-Gm-Gg: AZFdTZc3NILT6wedMx5q9FB9aziD7qtxawUjevo9v3p2efenkKD4x752DfZmBHF1wIg
	LUto7/xx6q4YX0EMWcK239Gt46LjFCFto2lDH1XzqFz1vSmhSU8DXXaWO6tJE3kn/Q3eZEG7tC2
	xeeuTsTgkYOSzwR7RuH9gvsnzumCk9Q+HU+tcOam7wAaO6MFsVBLO/Hbj84gSszQG5S5AiXApfE
	3UzFv5Jh/SfCKAvKswJ2ouQtz74jTZlCvSxhIw6SPuzR3yh/AVJRPRZ0txkSisaATwo1Rt6F1VW
	q3mzU3OpMwYGpPF4/XqmM/SZAcz2mi9phOy6ip3YXQY8rVwGkKnmOvrbj6U+fpsj803EfvwbgZT
	U94TfuH+6HdTh992si3UTVsS+HwYrajXRA5LOc9w8E6x6Ibw/Juty11v+j2mZhYA9eG7uMJMGVY
	B0UhfB7rrALhx4PD81c+8qCnsh3cp2OcuIt3bigtRBs9/ZwSBtsZvrIuJ/u8zDNXCJEI4jJZXJI
	Vfa9ifi1CTVcM3B6AxT8OKl+zGFNStmhyUolpI8GmPe89Uz/1rMOUdHq07sdXxT8iScNYJpEctq
	Dx6B1eOuUg==
X-Received: by 2002:a05:6820:2d0c:b0:71b:3f51:48 with SMTP id 006d021491bc7-73abddb2f58mr17971483eaf.3.1798629280459;
        Wed, 30 Dec 2026 03:14:40 -0800 (PST)
Received: from [172.17.0.2] ([132.196.55.113])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm22885026fac.11.2026.12.30.03.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:14:39 -0800 (PST)
Message-ID: <6b34e79f.b7dfa6b4.56039.675b@mx.google.com>
Date: Wed, 30 Dec 2026 03:14:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1248167551025627815=="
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
To: linux-bluetooth@vger.kernel.org, ye.he@amlogic.com
Subject: RE: Bluetooth: hci_aml: prepare for Amlogic W165S1 support
In-Reply-To: <20261230-bt-aml-hci-aml-refactor-v3-1-34f2cd41c7d4@amlogic.com>
References: <20261230-bt-aml-hci-aml-refactor-v3-1-34f2cd41c7d4@amlogic.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1248167551025627815==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256832/

---Test result---

Test Summary:
CheckPatch                    PASS      1.15 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.52 seconds
SubjectPrefix                 PASS      0.20 seconds
BuildKernel                   PASS      19.04 seconds
CheckAllWarning               PASS      21.85 seconds
CheckSparse                   PASS      23.40 seconds
BuildKernel32                 PASS      19.40 seconds
CheckKernelLLVM               PASS      20.36 seconds
TestRunnerSetup               PASS      463.39 seconds
IncrementalBuild              PASS      20.89 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v3,2/2] Bluetooth: hci_aml: split firmware parsing into legacy and extended helpers

1: T1 Title exceeds max length (84>80): "[v3,2/2] Bluetooth: hci_aml: split firmware parsing into legacy and extended helpers"


https://github.com/bluez/bluetooth-next/pull/1474

---
Regards,
Linux Bluetooth


--===============1248167551025627815==--
