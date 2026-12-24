Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075839;
	b=CB4ruBRTvamJSsgxFku17ghSEk9KPQSrYJB3xNn3dewCGY+t74o0UUNVK2Z4OGpIFXch
	 /p6pumtqE8q87r7bTqoNbKZVZsZWyghJsUSJS3YKFRuG5qRs7oSMT36rP66al5hhfXMVt
	 2NPPRTflm0BjrQ0upVXMNNcP7QFrZUzyuQgtGTZ+4WMNzrpB4abqftcJSKN6fVbp/vVNw
	 SUkkgHzZrQlDgDMTuJ1adRyqaVkRS++5jqGzwyDb9AIvr45NbOFGKa83EHwU1h6Wzr/cu
	 XEanTd5W+FoJdAoYYeTB0nBUpXrioPwEJjQHlc2+rDIKzzsEojhKzyPpbV1UnNPhDhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=i4RHIjQY7b1YlF3gQJMak6xfpBv+bby5dc7f/MGrgE0=;
	b=EY9xrPFk0z/uR6iHQLwiaTPcuGAVvNM2hdZOqMSDH6dKFglNcsgbM6VUg/3oSUxjThE/
	 6xDAg0kV02jBYTMeE+HredLnSb4twLxijG1wnYwVTpRzQQtLL5QsYSHfG1iAHr1n5XJ8X
	 6+FrETA06pHZ+qp01kWxIB+bORwQtu6O6aHkRq0wbcn4ay7aRFm14BgNNsgj0dy0T4/V+
	 hcazdZK0CXJRBZMahA3gYvWesWr3/PH/FLA4U9TpUBAkIr57L4dVSobjustGzrwVhcxvJ
	 NZvO/D/cie6RmxNm+5m0DgnVOEkbxW5Sx+9qVZyIUUrAAbHNJVge0WxYrFmb7Equ90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFsSA6+2;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3675606A334
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3675606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xFsSA6+2
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso969506f8f.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075837; x=1798680637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4RHIjQY7b1YlF3gQJMak6xfpBv+bby5dc7f/MGrgE0=;
        b=xFsSA6+2fs/aN+bMFdXvTXGe9AZHBZ1YcLChxINsjO6NfiWYbFm1DxO2mKh+pzcpF5
         JcmFejP9GNNhRHacGf1mrux3+o6KzY9zW/Qb1CZc90/3fUwnk+q6WXlxp1Ca9sYF2Pf0
         x5YMGLmi4oUOm/cClERbfpt6T7/bZ1AlHtFrWJ4ZQTZdHV9GWQa6DSW+ta5XlHjWAUk3
         BFerIYXQHAJuwRxoBCGAesfdsQ3qKrCXjbXa9YnCWFYXfclgeLyoErLLAnLa8aIH/vwK
         tgXqv75hhhxcIB7xADF1Z+/UJHnNFGdhT4y33FdBkVi8HcVPf0rUPh4Iwk1aVjjudDuV
         ixpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075837; x=1798680637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4RHIjQY7b1YlF3gQJMak6xfpBv+bby5dc7f/MGrgE0=;
        b=XxQjlLs0j2MBSAmGWSsF8XhLA/vxvS5DuQIB7i9AeFovsZgIXVoW+Chv3vro6whhwG
         z4IIA3eDktI8WNyISSbvns/ORZ5cY668PfzxWY+mMm2T3y76J5a2eFVk9VtTPvlj0OSm
         /0aghHgzRBxZM1f139r/lkgRP7mN9DlesgmsogesINpX+Ur1GInIkG3PfWLOc7RDkrsp
         ozTYREPxuxVzgc8lRaoOE950NclPQ0icB65CmfpGEnu8TXNgPKRjy1OIkvsTzetUCaQs
         ZkYTp8sDcR6vSVBBueEbR/uZxTa/xZkVRbMxikiz+tp0jzaFsshUA0gu+BFobVVCknAL
         HGiw==
X-Gm-Message-State: AB4q+uEeWMeD5MHbNd1gZAx9Qj2Ci3BBxIDzqolpoB41qVK4bjd2LQcE
	yGp6J/2xemuVd/baUdHgTnHrrSXBSWQmbz9qbuNxN/IJukbxSfLsraH+Vqkd
X-Gm-Gg: AZFdTZfNxEH2b0FwgS6j0QzBoggCnMEbSbsvT6D2vLXtndZhmHZoOr2MmWR1LAhm51y
	SZmFewQ+ttEXdTBJEkvEREyNTTiIi3KEBUI92QtTlGG9OpXoEaPhcwNXJzwgXA6gnA1FQ/40ZCP
	oOjAbk+BTHGRfcDaQiXXOvEYxuuHUDI/yIIwVgXbjYiNyv/fY/bJ9rw5k9WeU7f3YgEMWpqYXRq
	Cn6IzTSMxoPgYSPxI4Drx2vzF73tUJglC57rvlnbuJAjI21d2U/fRYwVodjhh2yeCPFA+uK8c6r
	bc28tzjRO/BTR/OG3eUsczjl+2Slh37ySZGtWkvEaSH4YE7mQkh+/XchDM1rH+bBWBTMATvBAfi
	bBDUBpZMHIZusjVQR/FnpGk35rldXj2KM27qv23RVyMV2PFxRIQLzQmAxKy/jcEfhA3NeOTjgPk
	jEe0krp+5SbQZNCX18ht6OJh84Ej9fp/9mm2yfx9/I7iblQk5aATIO5zmO2yr6LQDpUawr+kXn3
	6OrlrUcN+6kBYiFWnullhy+QbMrD9qWvB8JCiRInRMlLyWQIXbue0fCH0Ix2j/5k1m26pJLAbbj
	NwEoTsFwsGlYJgSFjYSqWH1wfp1ifalg5l0d
X-Received: by 2002:a5d:59c2:0:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4effb797346mr13108989f8f.1.1798075837411;
        Wed, 23 Dec 2026 17:30:37 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm8835218f8f.39.2026.12.23.17.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:30:37 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH] Bluetooth: btintel: validate ACPI package element types in btintel_set_ppag()
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013028.2467182-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261024205942.4056250-1-tristmd@gmail.com>
References: <20261024205942.4056250-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

Hi,

Friendly ping on this patch from October.  Any feedback?

Thanks,
Tristan
