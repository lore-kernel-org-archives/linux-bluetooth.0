Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474026;
	b=xkD7NjAkatmwVEl7d9TFhf2L2ir6HBrr05NMtos9lqWngn0JfgZ8gDpnZ4UU3MsY5Vrr
	 CCvClEUw8G3zNbPzKWrMAgngbO8HB/ZeDC2LKEOONamWI2UWbgXHdP9xR92C9Ejp8MD5d
	 8pXU2fm0RnrGTlkoDimkrSn17XZrhCZQYuS9Gzal5n3F2eMAWk/xxpsLIPrLrXJSZE20x
	 68yVZR73j+zoP3pPZtK1oAD6/PP1e/txll8NkUZ1D3zZAvGIhtuO4W6kVOInw5mqGZJSM
	 eCvVR0oiZR3cLdkY+NacQN2U5XArpE3YlMcjp77s5dIpbGWEdYQYjP9G4ORgGTmjtRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=zfeo5aLM/sFU0Ep3LZuIJdLs9JAavNIwOl2c9xE5wwk=;
	b=RpDygMB7kW9EktqFunaRhsMrAYNvzE4yAQjdIvkXkxV1eIzVc0B4CFW2mzhW+k4vXMs7
	 VhwI/iXPvd8OqAhN8yNqqpscaZKGX2OApBGJltIKrqsLkbNkGLyiGzpjWLw63+ERB18NI
	 aiNPclShp7Ty10Wc9Jbm8YDD5+Wwi7CC9z2GKL1vs4FJ2y99xRweCGdp3KFhyOU+vzs6F
	 5QJVkvHHBaqjPIx9aVwQ7cqv0QLoN+qh1wmTksxZpzCPTBNZVW2gzj3st6Ztv+0cAq8bD
	 B0/idCLMsh4ucZBUP80RqFsfFrk2SOcnxLziUd+ZKLlZ+YV8ITEXKfCgjzOKkMMmreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkPevKt7;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060E4606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 12:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060E4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkPevKt7
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so3280370eec.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 04:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474025; x=1797078825; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zfeo5aLM/sFU0Ep3LZuIJdLs9JAavNIwOl2c9xE5wwk=;
        b=zkPevKt7b6aLWOrQO/ed/JUiML1H89vwE0nEUY4XsDPIILb9PLia5h4aU+gh0oOrRS
         KTx7Ow6XTqWk7dE0quQsryPL+hxuGZBbuZit5jMZ0cq6x/gzmMEcWr+D+cSKV9RO3AYG
         SdHFCeMm2bWe1wKN+ra7PigsPDJvtoJXv0oE4IftnqN9/mZmPfI5RC3kb8uHL0/omwiA
         eb1cgzZL4tgrz8coD/Fq0RHYi3TqPK1MH+2RiF3MnsDS3uByEe/tKn4YTM9L7MJOsyu8
         F38aE0ejO8bTnoyb3CTVvKwAP3CLaDMj2z+hQPHBP5UNeLRRt5jaIG4KJfDy1l/9iblN
         yiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474025; x=1797078825;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zfeo5aLM/sFU0Ep3LZuIJdLs9JAavNIwOl2c9xE5wwk=;
        b=FtbuDCyxGs/8QB2xuNSqm9GlAEvkU36irsokqrHes11Td7JXp2Akd36E0lhhGkEVIt
         AdbGK5Dpo8FLChTvXLWyy+/82rSQWadMgeRFK0X1Te4BVDfaLDgt33GNPrzKTYfFFtj6
         dixk2h2eOsV9D8r5kTdA9h+wBpsDd+ibE7mBwKxwTDycTIsBcOmF/ygdwcSYb36rvqsb
         ksASdkjA/fIHIM8az/W+DwmjciwqNmTezCVXXxefkED/IVh4+VUleRS2IaeGBprSNISQ
         BYHvkVottzOJysDVaCXZgKteF9lDzIlxhT7CCblqBGFzqAEn8TCZjsw6NRvI8uMaT7UW
         oxpA==
X-Gm-Message-State: AB4q+uG2YDxWf82dWQrNmzUisNWwef/Kmup+9UEv9HPAQOr2lGOiw+Lk
	+JminfKI/g2LROM991JK/qRpbW8A020S20qIVY8yqTULRJVnzbcQSu1l3zxwQg==
X-Gm-Gg: AZFdTZdWbKlxU4Q24jghkhbGqAw3P+STjyUXfKs5G+U8bZ7MO+TWa1sXRe/MJr5q0N0
	1vmxrZ6+dPuEB+n653lf2NTlubX/CYN3qulb//KrLUfXrfnBpG72emGl/ZLsu8zKjUXDRRTdN4P
	dsFU1+0r3sq18QNa1UXf5NykeD9L7J8PS4flqHTHtTf6YBqSrJddr+m6z+WP8/Qqq1bUp2Vfusg
	oQkr6vDMrhFh5YEbC+OhF65I1k63W/Huc8umZpqi0aXPYZdKWZ7CnRy+u2TLgSvKjtivM+ahaeL
	W2xkHbdeNTzeAc98E5MN1nIxZTmN5nuNUo9wJAHXUwiUja6apEiJLdPS3KkuHuF+dcJCGeY2AA9
	BTcOFHf5VqDYUOourlephIugv2jXhyHBRNyl9oKXDZClV+YMRbrMk8Ulaf+sXW815YhzWoWlVBT
	9zOpoFQqBZCIiVB+Nx5uaNndzCgvJ+g+48QEciPd8/MBLUtKJOLPoQLOtjvUJ/4vQ8Q1zy7l4Wx
	psdZjOzb6fjaAFGqlYNjEawG6qYoEqub5SUS5eq7vAystpuL0uyIGbFlXOMFpOp
X-Received: by 2002:a05:693c:23ca:b0:386:a915:8b97 with SMTP id 5a478bee46e88-387521537c9mr4972224eec.27.1796474024529;
        Sat, 05 Dec 2026 04:33:44 -0800 (PST)
Received: from [172.17.0.2] ([128.24.162.214])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm26304450eec.7.2026.12.05.04.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:33:44 -0800 (PST)
Message-ID: <6b1404a8.0c4016f4.2930da.4aac@mx.google.com>
Date: Sat, 05 Dec 2026 04:33:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3649577049068429968=="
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
To: linux-bluetooth@vger.kernel.org, xiaqinghuan@mail.ustc.edu.cn
Subject: RE: Bluetooth: qca: add WCN7861 support
In-Reply-To: <20261205050048.2994538-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261205050048.2994538-2-xiaqinghuan@mail.ustc.edu.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3649577049068429968==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232657/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.33 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      0.52 seconds
SubjectPrefix                 FAIL      0.16 seconds
BuildKernel                   PASS      31.43 seconds
CheckAllWarning               PASS      34.88 seconds
CheckSparse                   PASS      37.53 seconds
BuildKernel32                 PASS      31.05 seconds
CheckKernelLLVM               PASS      34.16 seconds
TestRunnerSetup               PASS      741.37 seconds
IncrementalBuild              PASS      30.29 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2,1/2] dt-bindings: bluetooth: qcom,wcn7861-bt: add binding
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#120: 
new file mode 100644

total: 0 errors, 1 warnings, 72 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15056995.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2,1/2] dt-bindings: bluetooth: qcom,wcn7861-bt: add binding

19: B1 Line exceeds max length (88>80): " create mode 100644 Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml"
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1293

---
Regards,
Linux Bluetooth


--===============3649577049068429968==--
