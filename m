Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359570;
	b=pcdfrl7sMIb8gZFdBMpjJM+CIQYlHWZ+mCMythO791MGNczpNOyVLKC7Wi73uYCnYvC6
	 e+WNZ4Jt117uyOvKMqPBXRP0rVne3jLRPjX6tpYX5lDZOAZ/fUKtBA+F0+ic7NrtrR9rx
	 dQ45HuZfHnBkzpKldB7CDudCpYSSPwc9XefJ7fJMgDqMpIeG9v9Zs94tjdJqZknxXFKJs
	 8FEs0G/7iOMi0koh/ouzXNOep/OVUFTTdHzm8N4KEklPRMVILHc/WSK5TiEmhznDT8uh/
	 nzy2YpQ1D5XfZ+gs3rZfFdYRlXy2OxkJjqcoyFbd2uS1M1k58m/RaRhVAGXBdwMTtkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nl9AMhaKl4oj0xAcXSajdbzJ8gx3SneCGNbUMZxpns8=;
	b=P3JtZ7htblF/H7CYxU/p3aiwXkaAD3o5d7sU/YHiJMMjZCerBVqlgnTL9DpjppI8i/Bb
	 OmwR8k5WDs+fhdCgS+uwaFzZEQbSng5z4OnVPaKtgXsLpV+kJNU4rAzD20oCrU+dZZtHq
	 T+jXjyHZgNXCVFiWXY+SjsxJ4nvZMbruPpxfXmg2BCogupQ4VPTmp8gLbjpdBRQhMnovW
	 bpdtqeUq7Eg3/kuGL+LFjw0fIshxTw9UXa2BZK8mOeQ320B6QF8jJuD/FqJvHMOowKlK6
	 GE5iQUWT/jaEsVdMMXKatKhYyGKKnZ05YeUqJ2aohJgWv4X9vSL19duR9NHhBN/cD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W063q+St;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552F0606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 08:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W063q+St
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so40838695e9.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 00:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359568; x=1798964368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nl9AMhaKl4oj0xAcXSajdbzJ8gx3SneCGNbUMZxpns8=;
        b=W063q+StGYkYkH+Lw9+cL/gfjzC7xZsyZh7LoVaXom6iTUUfs36YsrDzgE9XlUFbES
         E96ZOXWYJd1z70S4LzxS8Q9HiCGJj/4uTcEPR8jM3XYEOEHS1XLo52twCME+wXUxvrmE
         5LjnUScr2lTCjxpPqMjLEQq4C0hFs9nC3xyPsWmB5n9OQEoKpIU2ny6ybCD69qdL5/hT
         fUf2cMuZPUOwpCtAKGdfFMoR6BeDOUgaJkV6Qc2rIJROfrI3vfXii9gvosCUi2UI+5F4
         Yra3hT0tlaKu8wymBjyit3Z0r4+4JxjIHeWLXT5yaVguTAnM/eD/1jI8QuP77ng60AG3
         MChQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359568; x=1798964368;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nl9AMhaKl4oj0xAcXSajdbzJ8gx3SneCGNbUMZxpns8=;
        b=f5wX0QotcjwlbWUjN46cDsmS3LOUpH3qU5ecgw/crVvs53jVtxn33VueTfRx7y1cFy
         cz+5y4f1K5pUtJEccqf5Y8aSr4lp0wfYUHKGW/plAv6QY2JPlqEKuQJDLaH04MkDqu6E
         lFRRyeRJEzps/VQsSNQPsC5egX2powaA/pG11FzFdsipns6GzJdT3nd2+xMlxsO39phC
         6cr0BfeYf3ltlS3zELPWLpMkTCxDvoMTh0+l3GTd5Dhta1KEhirm73egsnOIXUei3d3F
         k4L6M+UkjzGn+uLCFTNrYRjBkplJ/9vLAF1bBEOl7xhZQACteZqOTAD2uxyHXbs7pvUa
         EgbA==
X-Gm-Message-State: AB4q+uEyg4c/Zz0J+xWmv0F0Ja+T35xIUr0BZh/+hpqxpdlg5oalEGQV
	A2hs2m2BfL3NGe1MsBaGBfcBu8ug53oPqYAjCSJdhqyrbWuVERZ0mpZE
X-Gm-Gg: AZFdTZcIMMtaYG5+ZJD3n3VYTDRPOMoIVyI03Bmg8LNPLJ2DUVdpC9w8lIQbGAd7V2F
	Z5Ks8V+Oxl7qzM447nQfPsdmDo1wKtaGBePTszlmQY6ukpacZ3Fhmopb5EKlyRJfhoJWQdm0w4U
	imvKSQMCPTJ1178sfTaDPOciLNawngWMbIAS5r2dHyOhztwq4BigQCVXlY0oxmaZYlg+1nxo+b5
	j/VThyeTvUVJiVBJGI9NS1HBEiDt8NemNyzbZA8cPmUT3/D7xIR4bR2pY9GFmQA0ch+apum122R
	r07GvspdaFrBcmXl1MoBxe5hmNBZoQ0+g230gmIqKaS7BALIT0TdbRSCcgn7sH3A2OkLwKZK9cS
	qIIQYRHPLgZc3WY22erE1OJ+qyQmvA/17CHk0I4Q0hnvZ3Zlda+7Dq04VhUDZwLDaMlqKaSKh7W
	Pjcn2hIWG8Lkrp9PSRPmIHJc9ns9AUbP8KO4Sr3JjK0PQfDFKAkRbHIB3dZdPJxUFSs2tF1l2u3
	xkgbthkVV/fnCQEpPPf/rblKagkTF+GZNPM5r8Gfs3VprHW3ehgsrRlo+t6/HpFwdF5Kl3y4vMh
	HTUJ/7G/f+rGgR0iuQv38GyWl8TD3G2AQKxGQcYD1lGN5faxUqA=
X-Received: by 2002:a05:600c:a00e:b0:4bd:ba56:1019 with SMTP id 5b1f17b1804b1-4bdcf8b47a3mr288701795e9.19.1798359568373;
        Sun, 27 Dec 2026 00:19:28 -0800 (PST)
Received: from cachyos ([185.35.177.71])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm626005455e9.5.2026.12.27.00.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:19:26 -0800 (PST)
From: Yoan Dimitrov <yoan.dimitrov@gmail.com>
To: Amir Abudubai <amirabudubai@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: Re: [PATCH v3] Bluetooth: l2cap: Create temporary hcon for inbound LE connections
Date: Sun, 27 Dec 2026 10:19:21 +0200
Message-ID: <20261227081921.118797-1-yoan.dimitrov@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAEzAHR9u-gqVPAm9F7YDQBT0UBO=X06=596-5-AwyDGJHxNLsw@mail.gmail.com>
References: <CAEzAHR9u-gqVPAm9F7YDQBT0UBO=X06=596-5-AwyDGJHxNLsw@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Amir,

On Sat, 26 Dec 2026 21:07:48 -0600, Amir Abudubai wrote:
> I have a WIP you can try. Expanding V3 to central had problems with
> the existing conn objects, so this time I changed the pending queue to
> hold ACL.

Thanks, v4 fixes the problem on my hardware.

I did not use your 7.3 kernel package. I applied
bluetooth-early-acl-v4.patch (repo commit 6ffa321) to the v7.4
Bluetooth sources, where it applied with offsets only, and loaded the
rebuilt modules on a CachyOS 7.4.0 kernel. For comparison I built the
same sources without the patch. The btusb workaround I mentioned
earlier was not loaded in either run.

Same setup as before: RTL8852BU (13d3:3571, fw 0x127cfd78) as central,
Keychron M3 mini 4K as peripheral.

Without v4, 4 connections in about 2 minutes:
  - "ACL packet for unknown connection handle 16" twice on each one
  - the first three were each closed by the mouse after 30.0 s (0x13).
    I stopped the run before the fourth reached 30 s.

With v4, 4 connections (1 initial, 3 forced reconnects):
  - no unknown handle messages
  - none dropped. They stayed up for 133, 46, 46 and at least 40 s,
    until I ended them.
  - no kernel warnings, but this kernel does not have lockdep enabled

btmon shows the same two packets arriving before LE Enhanced Connection
Complete on all 8 connections:

  SMP Security Request         9.5 to 11.2 ms before
  ATT Read By Type Request     1.5 to 3.1 ms before

This corrects my earlier guess: the lost ATT packet is a Read By Type
Request, not an MTU request. Without v4 the host never answers it, and
the mouse disconnects 30 s later. With v4 the host answers with an ATT
Error Response and the link stays up.

I have not tested suspend/resume, BR/EDR devices or long uptimes with
v4. I can share the relevant btmon excerpts if they are useful.

As before, I used an AI assistant (Claude) to run the tests, analyse
the traces and draft this email.

Thanks,
Yoan
