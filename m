Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746013;
	b=brU5Fc0/fxCgoLb4271JeLmzpUoTx5gpheEi0KwsDecAQfnhfDnSzGWMyGIl1kv9mt6/
	 0OXaPQMMvA/7bNkgiVGZKA/qTf+kwcPmp2yXJJ+8vxLKupOJKznIjqFOGkhmghi+Ng4n0
	 c7F30CGv/gDg6fuXcgNV3w79JAyATcuYhH9p7+AA89P73maLNa6eKoz0Oc0QHMhWu/qBX
	 96jXMwWQJK/+j9jxvZi/4ZFSoy1vnGvIVQ9TNGI3XfYS3e7paKc4e0erDTA4njLXFVLNS
	 v+qWeCS6GwjvRdErfoPsR9hl4hsV/RoGmix5S85V9BzlzRNxlqCXTSyJ4UTh3m9Yv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=m0/hF0xNz0lGbgwvBr4dCQXJv3WnNKf83NeCdmvAS+w=;
	b=ymltfwnpDVj+/T/xtdcjC4DgppIt7qBwAkPLJeaeNJcs54afswPONPqLMk6sZs/mci27
	 k/2CW99BBzXF4V+3cf16SXbyNXiWLzgf0ZuUuVIeDQyBQcpk7D1/1Vr3A7qDZ2SdRQtDx
	 MsyWQ02AIUpMZNp1pPYCfS3k9KaMa6el3jHUEdJceCPQt7p/RnIeQnhXYiAUN8gY8lK/v
	 PHywFjJomZs2qkmG40zVxvl1va1MnRA+/gP30zEGTYQHTdbyQjA+V5LHTsgvqffSbSKe8
	 hsTJX0sMfNL7XQpt1s5GgOaY8EU3lLnc92iPcGTCWs0l4rCafP2T0hwSDBY9CfUX4MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAWSVuQM;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B12A606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 19:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B12A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAWSVuQM
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-580417d2c44so4829834b6e.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 11:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746012; x=1799350812; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m0/hF0xNz0lGbgwvBr4dCQXJv3WnNKf83NeCdmvAS+w=;
        b=YAWSVuQMOJJSacA8RJQe0ihHjWbLAhRcbEILrD6snVgsgGlaSDGWd49VBIeXKczYb4
         zPg9x3M+zgfHifR36Mw0ypHYOj86CJWDjTV5eyF9CYf08kY4IHKCr1P225YIxUKOyMos
         T/h0rf4JorzBVusWWfFUGik9mo519eTQLYcRKFU9nT4IZDYivtIREi3nHmTz5EXzRCoe
         lTeIr6tKjNmWrZS7/hqxilJsHkhmqOc/zL/QlovMPK0kYTjslv8nzyUXjz2HaOWx/cqn
         ccI/pHcmMznBhhxsitjRomDfPuPs1QM+XCYGxzBMNIj69F9/JxW0NKyBKwQDalE9Quxi
         CaHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746012; x=1799350812;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m0/hF0xNz0lGbgwvBr4dCQXJv3WnNKf83NeCdmvAS+w=;
        b=dkJOYRTvzgJyCNUo3HQBP16UJefaK9JKAqx31dvfvKfYsptJqKjN/dywlU1Vkxa7Iy
         PYGWDLw9b+hzDFKzRWuIZA4qFJt0hAAkfm+sQJWepMilBqe3e+LNxLpnmqTpxwxPjTi6
         UC5LcjLBGiXgavzVp/4z3l/9SXrNSXA4k6niUx5A98EdiD9chm3CalCADj+abvDNyK2G
         TEtUquqb3Rhx6ehLmBhDXoR1TGVX4fJZFCOL4KGk/gELKAVkz0L+qk2uB6SCFRArhZYQ
         6Yt97Q2aWPZjUqBm8GfEyEvFFmQ2ZsFfaEQk8bFuk9tL9s9PK8JcTcg7qyuJibxtrhYO
         IAsw==
X-Gm-Message-State: AB4q+uHAHFV7Jhcc3oxWtUlaHCRoxM4u2mX/MR9VZWYKYgYd57z13M7O
	vOmjyD1aX7MUib9Zp8MjzMoQlEiFe4DFKoWBziirIq8BMRCh5TMwjI+zqhcpEw==
X-Gm-Gg: AZFdTZdEHb4JdR+mD6f4c7l0y8eFTf+S92Qh8YsW95GYwNnTQnU2eCvmK2lhqxNo/VN
	wlmAV6duDJneLUkVn8oLzm1m9iGUThBYG/FQg30MKB3bIjIMzQEToB+rUh7l8gso4ssiEINCNGE
	F3HQsjr+4phg1mvuwHFgh22/IWFLEO6fX6lKSFdKkGQ2wvS78CJbo4rV6sLkoDvqmULc0xGdasW
	WUaSqPai1JJHmL4ulqMi/0C/d8R1EvOfNLHK+OCWftbS/FHuH19bmmkJBlyJhySVWBxuXbgePZE
	VesEc5hrkBc0L46wgWbJpIi6pv9LwVkz71JxpkYkibnNTGF3XCO6DEplEaHPMiFGRh/i4kY2NCP
	bhbdTnUccgGT7Eyv6Tq/vOzbS13EaYAn+B/TVLB0Br7W8qdp3RGU8RoMWwHkqz8jx97MFgVOOn6
	MOzt0ET30stC6VOmosDzK/9IFixE68yG14T9uWeiKbRoSmHTumitBxZSBekFRaBL0SUrYUaLR/P
	DMvjf6xQhZE67IHCGbw4gyQeyJK/pvluPVF3eYmUKlnl2J4c8xyjM0UG/nS/Nt4Clp9pPLrGHWL
	2cJQTAcITA==
X-Received: by 2002:a05:6808:6b96:b0:579:2ebf:822b with SMTP id 5614622812f47-589a334eb7bmr23766066b6e.40.1798746012209;
        Thu, 31 Dec 2026 11:40:12 -0800 (PST)
Received: from [172.17.0.2] ([40.124.249.218])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm28442532b6e.4.2026.12.31.11.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:40:11 -0800 (PST)
Message-ID: <6b36af9b.2d068c7b.180c3e.9134@mx.google.com>
Date: Thu, 31 Dec 2026 11:40:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2992228639703209452=="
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
To: linux-bluetooth@vger.kernel.org, aluvala.sai.teja@intel.com
Subject: RE: Bluetooth: btintel: Add FSEQ support to the Intel BT driver
In-Reply-To: <082cd03d3514ab5f8d2a9b408b584598094020cf.1798710844.git.aluvala.sai.teja@intel.com>
References: <082cd03d3514ab5f8d2a9b408b584598094020cf.1798710844.git.aluvala.sai.teja@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2992228639703209452==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257849/

---Test result---

Test Summary:
CheckPatch                    PASS      4.35 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      1.90 seconds
SubjectPrefix                 PASS      0.76 seconds
BuildKernel                   PASS      19.37 seconds
CheckAllWarning               PASS      21.91 seconds
CheckSparse                   PASS      23.71 seconds
BuildKernel32                 PASS      18.64 seconds
CheckKernelLLVM               PASS      19.14 seconds
TestRunnerSetup               PASS      429.96 seconds
IncrementalBuild              PASS      30.96 seconds



https://github.com/bluez/bluetooth-next/pull/1487

---
Regards,
Linux Bluetooth


--===============2992228639703209452==--
