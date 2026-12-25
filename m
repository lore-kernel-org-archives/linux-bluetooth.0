Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235685;
	b=e7QOuDt8NOKpRlr3x2EJd/PRYuj8TltzDnoc2ons6YHM/hx5q/KMrQpaN8IZH5omUEsT
	 F8XQEp/hc7BB1NvDwYD1eJFZZcdZ4m68P4kTOSn/tjTElHmXAZnA2TuExjnRYPYK9DRMI
	 vUqpaxSyKWD+Cz4pxMm0yc/s4XjYElzaZIqD8XIr8JfE9NYVMLfLL9lAREgiguY/kRzQ+
	 WFgP+fDIQM2tWTyCtV6+fAO2yifIhgw8x+CEGxxUZ+l/nE4Q3tP0iq2rNz3eS6KWrvDxa
	 JWtEn0bVP2xldl955xSWfh5XFoA88z+GHCHV8hit2+UXLC101CSmC0ziNlNmaIBlJCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=F2pzzchQim00Zu/YVtM/DeddhobVHhqEcgM4Ntl62JU59znTucJVqpTf44Mbpop2+SAr
	 D3mr3cw6z17xQgm+RQZn8x8XtiwwF/bxnxq3zAFhSvKgShvFAdHiEh41xExntnkMqzx10
	 n1vzuoaLGkl4LT53IzgwZ5v5jjkbUg8mmlVQjv+MLf55sRQsmb0vZTuN6aqdm2itiIQSu
	 3WRK+lbjphWcPLUwuHnM+JqaLqG4fpsU9P3uQ8pxBLsKbgDWfJ6ULDLZ9HwjTloPcFoA4
	 OGV+p22qskhENbd1+tmpSFC5kzsBjhNwVa4jJqyRpq0t1yi2tCgKo0QRda9ZNLOx+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flXZGY70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B03606A31A;
	Fri, 25 Dec 2026 21:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flXZGY70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33391F000D9;
	Fri, 25 Dec 2026 21:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798235685;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=flXZGY70xPDRWUF35b8ozsJFi7p3gZQbJUEdkJrnHqUZMSATg3Aip+tftpBCEyfvq
	 hxmAu6UTpWthY0OCcS0SLpBDYVs/8lLivZq23mmOjobtBpWemKk1b09Aph1bDXweSy
	 n1mA5ljgYK2nEZ0B3SBjheFC2xJa5NjPzoUcGJ7SBxNVjoabYY0btMK3wz8OTG3ELs
	 XrwxlS3bMFvckjF6TckapeIXmhWwON7wG0FFu4uafEZv+z8QbZo78R6jmO5qJmIzyj
	 NDi0TRjp9TEImtaqcS9oGDlI/z+TQyrwl6LM2vtVysUA6dXYkQYaAry6wtaDHFsyf+
	 PtGnHdjktJj/A==
From: netdev-bot+sinfo@kernel.org
To: Daniel Owens <dowens@arescorporation.com>
Cc: "marcel@holtmann.org" <marcel@holtmann.org>,
 "luiz.dentz@gmail.com" <luiz.dentz@gmail.com>,
 "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: 
 Re: [PATCH] Bluetooth: SMP: reject out-of-order Pairing Confirm in SC mode
Date: Fri, 25 Dec 2026 21:54:44 +0000
Message-ID: <179823568450.3287.1550399226875306723@kernel.org>
In-Reply-To: <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
